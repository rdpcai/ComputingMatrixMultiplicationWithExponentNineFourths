import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPolynomialAlgebra

theorem splitPolynomialProductSum (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_leftCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_rightCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_terms : (∀ (_v6_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)), (∀ (_v7_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)))) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount _v5_rightCount) (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount
    _v5_rightCount))) => (_v8_terms (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_leftCount _v5_rightCount)) _v9_index)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_leftCount _v5_rightCount)) _v9_index)))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun (_v10_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v11_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v11_left _v10_right)))))) :=
  (fun (_v12_coefficient : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v3_variables)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun (_v13_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v14_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v15_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v15_left _v14_right)))) _v13_right)
    _v12_coefficient))) (fun (_v16_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount _v5_rightCount) (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount
    _v5_rightCount))) => (_v8_terms (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_leftCount _v5_rightCount)) _v17_index)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_leftCount _v5_rightCount)) _v17_index))))) _v12_coefficient)
    _v16_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun
    (_v18_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_leftCount (fun (_v19_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_terms _v19_left _v18_right)
    _v12_coefficient))))) (fun (_v20_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount _v5_rightCount) (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount
    _v5_rightCount))) => (_v8_terms (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_leftCount _v5_rightCount)) _v21_index)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_leftCount _v5_rightCount)) _v21_index))))) _v12_coefficient)
    _v20_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount _v5_rightCount) (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount
    _v5_rightCount))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun
    (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_leftCount _v5_rightCount))) => (_v8_terms (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_leftCount _v5_rightCount)) _v23_index)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_leftCount _v5_rightCount)) _v23_index))))
    _v22_index) _v12_coefficient))) (fun (_v24_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount _v5_rightCount) (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount
    _v5_rightCount))) => (_v8_terms (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_leftCount _v5_rightCount)) _v25_index)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_leftCount _v5_rightCount)) _v25_index))))) _v12_coefficient)
    _v24_nextValue)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount _v5_rightCount) (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_leftCount
    _v5_rightCount))) => (_v8_terms (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_leftCount _v5_rightCount)) _v26_index)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_leftCount _v5_rightCount)) _v26_index)))) _v12_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun (_v27_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_leftCount (fun (_v28_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_terms _v28_left _v27_right)
    _v12_coefficient))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_finProductEquiv _v1_F _v2_ring _v4_leftCount
    _v5_rightCount (fun (_v29_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (fun (_v30_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_terms _v29_left _v30_right)
    _v12_coefficient))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun (_v31_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v32_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v33_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v33_left _v32_right)))) _v31_right)
    _v12_coefficient))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun
    (_v34_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v35_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v36_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v36_left _v35_right)))) _v34_right)
    _v12_coefficient))) (fun (_v37_other : _v1_F) => (@Eq _v1_F _v37_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v5_rightCount (fun (_v38_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v39_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v40_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v40_left _v39_right)))) _v38_right)
    _v12_coefficient))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun (_v41_right
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_leftCount (fun (_v42_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_terms _v42_left _v41_right)
    _v12_coefficient))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v5_rightCount (fun
    (_v43_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v44_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v45_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v45_left _v44_right)))) _v43_right)
    _v12_coefficient)) (fun (_v46_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_leftCount (fun (_v47_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_terms _v47_left _v46_right)
    _v12_coefficient)))) (fun (_v48_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring _v3_variables _v4_leftCount (fun
    (_v49_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v49_left _v48_right))
    _v12_coefficient))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun (_v50_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v51_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v51_left _v50_right))))) _v12_coefficient)
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun (_v52_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v53_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v53_left _v52_right))))) _v12_coefficient)
    (fun (_v54_other : _v1_F) => (@Eq _v1_F _v54_other (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables
    _v5_rightCount (fun (_v55_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v56_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v56_left _v55_right))))) _v12_coefficient)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun (_v57_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v58_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v59_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v59_left _v58_right)))) _v57_right)
    _v12_coefficient))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring _v3_variables
    _v5_rightCount (fun (_v60_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v61_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (_v8_terms _v61_left _v60_right)))) _v12_coefficient))))

theorem multiplyPolynomialSum (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_factor :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)) (_v6_terms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) _v4_length)) : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length _v6_terms))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_length)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables _v5_factor (_v6_terms _v7_index))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v9_currentTerms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables) _v8_bound)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v8_bound _v9_currentTerms))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v8_bound (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_bound)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables _v5_factor (_v9_currentTerms _v10_index)))))) : Prop)) (fun (_v11_currentTerms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_zero _v1_F _v2_ring _v3_variables _v5_factor)) (fun (_v12_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_induction : ((∀ (_v13_currentTerms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) _v12_previous)), (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v12_previous _v13_currentTerms))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v12_previous (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables _v5_factor (_v13_currentTerms _v14_index)))))) : Prop)) => (fun (_v16_currentTerms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previous))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v3_variables (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previous))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v12_previous (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous)) => (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previous _v17_index))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previous)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v12_previous (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous)) => (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previous _v18_index))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previous)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v12_previous (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables _v5_factor ((fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous))
    => (_v16_currentTerms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previous _v20_index))) _v19_index)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_add _v1_F _v2_ring _v3_variables _v5_factor (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previous))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v12_previous (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous)) => (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previous _v21_index)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_congr _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previous)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previous)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v12_previous (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous)) => (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previous _v22_index)))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v12_previous (fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables _v5_factor ((fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous))
    => (_v16_currentTerms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previous _v24_index))) _v23_index))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v5_factor (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previous)))) (_v15_induction (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previous)) => (_v16_currentTerms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previous _v25_index))))))))) _v4_length) _v6_terms)

theorem polynomialSumMultiply (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables) _v4_length)) (_v6_factor :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length _v5_terms) _v6_factor)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_length)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v5_terms _v7_index) _v6_factor)))) :=
  (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length _v5_terms) _v6_factor)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v6_factor
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length _v5_terms))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_length)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v5_terms _v8_index) _v6_factor))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_comm
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables
    _v4_length _v5_terms) _v6_factor) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v6_factor
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length _v5_terms))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_length)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables _v6_factor (_v5_terms _v9_index))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_length)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v5_terms _v10_index) _v6_factor))) (multiplyPolynomialSum _v1_F _v2_ring _v3_variables
    _v4_length _v6_factor _v5_terms) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.polynomialSumCongr
    _v1_F _v2_ring _v3_variables _v4_length (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v6_factor (_v5_terms _v11_index))) (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v5_terms _v12_index) _v6_factor)) (fun
    (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_comm _v1_F _v2_ring _v3_variables _v6_factor (_v5_terms
    _v13_index))))))

theorem multiplyPolynomialSums (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_leftCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_rightCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables) _v4_leftCount)) (_v7_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) _v5_rightCount)) : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount _v6_left)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount _v7_right))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v8_leftIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v9_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v6_left _v8_leftIndex) (_v7_right
    _v9_rightIndex))))))) :=
  (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount _v6_left)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount _v7_right))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v10_leftIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v6_left _v10_leftIndex)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount _v7_right))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v11_leftIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v12_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v6_left _v11_leftIndex) (_v7_right
    _v12_rightIndex)))))) (polynomialSumMultiply _v1_F _v2_ring _v3_variables _v4_leftCount _v6_left
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount _v7_right))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.polynomialSumCongr _v1_F _v2_ring _v3_variables
    _v4_leftCount (fun (_v13_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v6_left _v13_leftIndex)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount _v7_right))) (fun
    (_v14_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v15_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v6_left _v14_leftIndex) (_v7_right
    _v15_rightIndex))))) (fun (_v16_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (multiplyPolynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (_v6_left _v16_leftIndex) _v7_right))))

theorem weightedProductCoefficient (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_leftScale : _v1_F) (_v5_rightScale : _v1_F)
    (_v6_outputScale : _v1_F) (_v7_left : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables))
    (_v8_right : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)) (_v9_coefficient :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v3_variables)) :
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    _v9_coefficient) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_leftScale _v5_rightScale) _v6_outputScale) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left
    _v8_right) _v9_coefficient))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale _v6_outputScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))
    (fun (_v10_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    _v9_coefficient) _v10_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))
    (fun (_v11_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    _v9_coefficient) _v11_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_outputScale _v5_rightScale) _v4_leftScale) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left
    _v8_right) _v9_coefficient)) (fun (_v12_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    _v9_coefficient) _v12_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient)))
    (fun (_v13_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    _v9_coefficient) _v13_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_outputScale (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))))
    (fun (_v14_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    _v9_coefficient) _v14_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_outputScale (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)) _v9_coefficient)))
    (fun (_v15_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    _v9_coefficient) _v15_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_outputScale (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale)) _v9_coefficient))
    (fun (_v16_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    _v9_coefficient) _v16_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)) _v9_coefficient)
    (fun (_v17_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    _v9_coefficient) _v17_nextValue)) ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_comm _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_interchange _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale) _v7_left
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale) _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_comm _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_assoc _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v6_outputScale))))
    _v9_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale)) _v9_coefficient))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient_scalar_product _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale)) _v6_outputScale
    _v9_coefficient)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)) _v9_coefficient)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale)) _v9_coefficient)
    (fun (_v18_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_outputScale (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v5_rightScale)) _v9_coefficient))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v18_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)) _v9_coefficient))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient_scalar_product _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)) _v5_rightScale
    _v9_coefficient))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)) _v9_coefficient)
    (fun (_v19_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v6_outputScale (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v4_leftScale)) _v9_coefficient)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale _v19_replacement)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient_scalar_product _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v4_leftScale
    _v9_coefficient))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient)))
    (fun (_v20_other : _v1_F) => (@Eq _v1_F _v20_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient)))))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v6_outputScale _v5_rightScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale) _v4_leftScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_outputScale _v5_rightScale) _v4_leftScale) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left
    _v8_right) _v9_coefficient)) (fun (_v21_other : _v1_F) => (@Eq _v1_F _v21_other
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale) _v4_leftScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_outputScale _v5_rightScale) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v4_leftScale (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_outputScale _v5_rightScale) _v4_leftScale (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left
    _v8_right) _v9_coefficient)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale) _v4_leftScale) (fun
    (_v22_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_outputScale _v5_rightScale) _v4_leftScale) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left
    _v8_right) _v9_coefficient)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v22_replacement
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_outputScale _v5_rightScale) _v4_leftScale))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale _v6_outputScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale) (fun
    (_v23_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_outputScale _v5_rightScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_leftScale _v23_replacement) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right)
    _v9_coefficient)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring _v6_outputScale _v5_rightScale)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale _v5_rightScale) _v6_outputScale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale _v6_outputScale)) (fun (_v24_replacement :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_leftScale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale _v6_outputScale))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v24_replacement
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables _v7_left _v8_right) _v9_coefficient))))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v4_leftScale _v5_rightScale) _v6_outputScale) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_leftScale _v5_rightScale) _v6_outputScale) (fun (_v25_other : _v1_F) => (@Eq _v1_F _v25_other
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_leftScale _v5_rightScale) _v6_outputScale))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_leftScale (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_rightScale _v6_outputScale))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v4_leftScale _v5_rightScale _v6_outputScale))))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPolynomialAlgebra

end
