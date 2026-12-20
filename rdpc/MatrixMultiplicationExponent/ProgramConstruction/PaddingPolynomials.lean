import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.PaddingPolynomials

theorem substitute_polynomial_sum (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables)) (_v6_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_sourceVariables) _v6_count)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_sourceVariables _v6_count
    _v7_terms)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v4_targetVariables _v6_count (fun
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_count)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (_v7_terms _v8_index))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v10_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_sourceVariables) _v9_count)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_sourceVariables _v9_count
    _v10_terms)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v4_targetVariables _v9_count (fun
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_count)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (_v10_terms _v11_index)))))) : Prop)) (fun (_v12_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_sourceVariables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_constant _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v13_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v16_previous : ((∀ (_v14_terms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_sourceVariables) _v13_count)), (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    _v3_sourceVariables _v13_count _v14_terms)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    _v4_targetVariables _v13_count (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_count)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (_v14_terms _v15_index)))))) : Prop)) => (fun (_v17_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_sourceVariables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_count))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v3_sourceVariables (_v17_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_count))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_sourceVariables _v13_count (fun (_v18_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_count)) => (_v17_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_count _v18_index))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (_v17_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_count)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_sourceVariables _v13_count (fun
    (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_count)) => (_v17_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_count _v19_index))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (_v17_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_count)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v4_targetVariables _v13_count (fun (_v20_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_count)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images ((fun (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_count)) => (_v17_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_count _v21_index))) _v20_index)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_add _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (_v17_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_count))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_sourceVariables _v13_count (fun (_v22_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_count)) => (_v17_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_count _v22_index)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_congr _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (_v17_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_count)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (_v17_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_count)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_sourceVariables _v13_count (fun
    (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_count)) => (_v17_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_count _v23_index)))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v4_targetVariables _v13_count (fun (_v24_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_count)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images ((fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_count)) => (_v17_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_count _v25_index))) _v24_index))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (_v17_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_count)))) (_v16_previous (fun (_v26_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_count)) => (_v17_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_count _v26_index))))))))) _v6_count) _v7_terms)

theorem substitute_neg (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables)) (_v6_value :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_sourceVariables)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value))) :=
  (fun (_v7_exponents : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v4_targetVariables)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    _v7_exponents) _v8_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v9_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value)) _v7_exponents) _v9_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value)) _v7_exponents)) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) _v10_endpoint))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value)) _v7_exponents))) (fun (_v11_endpoint : _v1_F) => (@Eq _v1_F _v11_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value)) _v7_exponents))))) rfl (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value)) _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_add_cancel _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value)) _v7_exponents))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    _v7_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) (fun (_v12_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value)) _v7_exponents)) _v12_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_comm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value)) _v7_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v7_exponents) (fun (_v13_endpoint : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    _v7_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) _v13_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value)) _v7_exponents) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    _v7_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) _v14_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value)) _v7_exponents) (fun (_v15_endpoint : _v1_F) => (@Eq _v1_F _v15_endpoint
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value)) _v7_exponents))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    _v7_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient_add _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images _v6_value) _v7_exponents)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient
    _v1_F _v2_ring _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v7_exponents)
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    _v3_sourceVariables (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v3_sourceVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value) _v6_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_sourceVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v3_sourceVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value) _v6_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables _v6_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_add _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value) _v6_value)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_congr _v1_F _v2_ring
    _v3_sourceVariables _v4_targetVariables _v5_images _v5_images (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F
    _v2_ring _v3_sourceVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v3_sourceVariables
    _v6_value) _v6_value) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_sourceVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg_add _v1_F _v2_ring _v3_sourceVariables _v6_value) (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceVariables)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v4_targetVariables (_v5_images
    _v16_index))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_constant _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) _v7_exponents))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.monomialEqual _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.zeroMonomial _v4_targetVariables) _v7_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v17_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient
    _v1_F _v2_ring _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v7_exponents) _v17_endpoint))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient_constant _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) _v7_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Bool.rec (fun (_v18_test : Bool) =>
    ((XMLPrimitives.ifThenElse _v18_test (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) rfl rfl (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.monomialEqual _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.zeroMonomial _v4_targetVariables) _v7_exponents))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value)) _v7_exponents) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value)) _v7_exponents) (fun (_v19_endpoint : _v1_F) => (@Eq _v1_F _v19_endpoint
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value)) _v7_exponents))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images _v6_value) _v7_exponents)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient_neg _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images _v6_value) _v7_exponents))))

def inputImage (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_lookup : (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)))) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables) :=
  (xmlSumElim% ((fun (_v5_outside : Unit) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) ((fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v3_variables _v6_index))) (_v4_lookup))

theorem matrixPolynomial_padding (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_largerRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_largerInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_largerColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rowsIncluded :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_rows _v6_largerRows)) (_v10_innerIncluded :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_inner _v7_largerInner)) (_v11_columnsIncluded :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_columns _v8_largerColumns)) (_v12_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) (_v13_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_columns)) : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v14_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring
    _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded _v13_column)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v12_row
    _v13_column)) :=
  (fun (_v15_exponents : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_inner (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v17_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v17_index _v13_column))))
    _v16_index) _v15_exponents))) (fun (_v18_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v19_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns) _v7_largerInner
    (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v20_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v20_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))))) _v15_exponents) _v18_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_largerInner (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) => (xmlSumElim% ((fun (_v22_outside : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v24_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v24_index _v13_column))))
    _v23_index) _v15_exponents))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v4_inner _v7_largerInner _v10_innerIncluded _v21_index))))) (fun (_v25_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v26_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns) _v7_largerInner
    (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v27_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v27_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))))) _v15_exponents) _v25_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_largerInner (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v30_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v29_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v29_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column)))))) _v28_index) _v15_exponents))) (fun (_v31_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v32_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns) _v7_largerInner
    (fun (_v33_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v33_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v33_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))))) _v15_exponents) _v31_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v7_largerInner (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v35_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v34_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v34_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))))) _v15_exponents) (fun (_v36_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v37_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns) _v7_largerInner
    (fun (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v38_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v38_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))))) _v15_exponents) _v36_endpoint)) ((substitute_polynomial_sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v39_index))) _v7_largerInner (fun (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_largerInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v40_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v40_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column)))))) _v15_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v7_largerInner (fun (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v42_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v43_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v42_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v42_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column)))))) _v41_index) _v15_exponents)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v7_largerInner (fun (_v44_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v45_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v44_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v44_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column)))))) _v15_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v7_largerInner (fun (_v46_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) => (xmlSumElim% ((fun
    (_v47_outside : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v48_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v49_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v49_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v49_index _v13_column))))
    _v48_index) _v15_exponents))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v4_inner _v7_largerInner _v10_innerIncluded _v46_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring _v7_largerInner (fun (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v51_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v52_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v51_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v51_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column)))))) _v50_index) _v15_exponents)) (fun (_v53_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) => (xmlSumElim% ((fun (_v54_outside : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v55_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v56_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v56_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v56_index _v13_column))))
    _v55_index) _v15_exponents))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v4_inner _v7_largerInner _v10_innerIncluded _v53_index)))) (fun (_v57_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_largerInner)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (xmlSumElim% ((fun (_v58_missing :
    Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v59_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (xmlSumElim% ((fun (_v60_missing : Unit) => (xmlSumInl%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v61_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v59_first _v61_second)))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded _v57_index))))) ((xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows))
    (_v12_row))))) (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner
    _v5_columns) (xmlSumElim% ((fun (_v62_missing : Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v63_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumElim% ((fun (_v64_missing : Unit) => (xmlSumInl%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v65_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns))
    => (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v63_first _v65_second)))))
    ((xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) (_v13_column))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded _v57_index))))) _v15_exponents) (fun (_v66_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v67_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v67_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))) _v15_exponents) _v66_endpoint)) (@Eq.ndrec (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded _v13_column)) (fun (_v68_endpoint : (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)))) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v69_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v69_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))) _v15_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (xmlSumElim% ((fun (_v70_missing :
    Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v71_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (xmlSumElim% ((fun (_v72_missing : Unit) => (xmlSumInl%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v73_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v71_first _v73_second)))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded _v57_index))))) ((xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows))
    (_v12_row))))) (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner
    _v5_columns) (xmlSumElim% ((fun (_v74_missing : Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v75_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumElim% ((fun (_v76_missing : Unit) => (xmlSumInl%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v77_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns))
    => (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v75_first _v77_second)))))
    (_v68_endpoint)))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner
    _v7_largerInner _v10_innerIncluded _v57_index))))) _v15_exponents))) (@Eq.ndrec (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsIncluded _v12_row)) (fun (_v78_endpoint : (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)))) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v79_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v79_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))) _v15_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (xmlSumElim% ((fun (_v80_missing :
    Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v81_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (xmlSumElim% ((fun (_v82_missing : Unit) => (xmlSumInl%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v83_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v81_first _v83_second)))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded _v57_index))))) (_v78_endpoint))) (inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (xmlSumElim% ((fun (_v84_missing :
    Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v85_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumElim% ((fun (_v86_missing : Unit) => (xmlSumInl%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v87_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns))
    => (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v85_first _v87_second)))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded _v13_column))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded _v57_index))))) _v15_exponents))) (@Eq.ndrec (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner
    _v8_largerColumns _v57_index (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded _v13_column))) (fun (_v88_endpoint : (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))))) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v89_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v89_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))) _v15_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (xmlSumElim% ((fun (_v90_missing :
    Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v91_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (xmlSumElim% ((fun (_v92_missing : Unit) => (xmlSumInl%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v93_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v91_first _v93_second)))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded _v57_index))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F
    _v2_ring _v3_rows _v6_largerRows _v9_rowsIncluded
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row))))) (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) _v88_endpoint)) _v15_exponents))) (@Eq.ndrec (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner
    _v8_largerColumns (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsIncluded _v12_row) _v57_index)) (fun (_v94_endpoint : (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))))) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v95_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v95_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))) _v15_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v94_endpoint) (inputImage _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded _v11_columnsIncluded
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))) _v15_exponents))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v96_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v96_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v97_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v97_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))) _v15_exponents) (fun (_v98_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v99_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v99_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))))) _v15_exponents) _v98_endpoint))
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v100_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v100_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column)))) _v15_exponents) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v101_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v101_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner
    _v8_largerColumns (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsIncluded _v12_row) _v57_index)) ((fun (_v102_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns))) => (inputImage
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded _v11_columnsIncluded
    _v102_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    _v57_index (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns
    _v8_largerColumns _v11_columnsIncluded _v13_column)))) _v15_exponents)
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v103_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v103_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index))) ((fun (_v104_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns))) => (inputImage
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded _v11_columnsIncluded
    _v104_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v105_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v105_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column)))) ((fun (_v106_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns))) => (inputImage
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded _v11_columnsIncluded
    _v106_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns
    _v57_index (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns
    _v8_largerColumns _v11_columnsIncluded _v13_column))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_variable
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v107_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v107_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner
    _v8_largerColumns (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsIncluded _v12_row) _v57_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v108_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.matrixInputLookup _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsIncluded _v10_innerIncluded
    _v11_columnsIncluded _v108_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner
    _v8_largerColumns _v57_index (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded _v13_column)))) _v15_exponents)) (xmlSumElim% ((fun (_v109_missing : Unit)
    => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v110_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (xmlSumElim% ((fun (_v111_missing : Unit) =>
    (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v112_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns
    _v110_first _v112_second))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v4_inner _v7_largerInner _v10_innerIncluded _v57_index)))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsIncluded _v12_row)))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput
    _v6_largerRows _v7_largerInner _v8_largerColumns) (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v6_largerRows
    _v7_largerInner _v8_largerColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_largerRows
    _v7_largerInner _v8_largerColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner
    _v8_largerColumns (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsIncluded _v12_row) _v57_index)) (fun (_v113_endpoint :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v6_largerRows _v7_largerInner _v8_largerColumns)) => (@Eq
    (xmlCoproduct% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))) (xmlSumElim% ((fun (_v114_left
    : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v7_largerInner)) => (xmlSumElim% ((fun (_v115_missing :
    Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v116_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (xmlSumElim% ((fun (_v117_missing : Unit) =>
    (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v118_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns
    _v116_first _v118_second))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v4_inner _v7_largerInner _v10_innerIncluded (PSigma.snd _v114_left))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded (PSigma.fst _v114_left)))))) ((fun (_v119_right : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_largerInner _v8_largerColumns)) => (xmlSumElim% ((fun (_v120_missing : Unit) => (xmlSumInl% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v121_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (xmlSumElim% ((fun (_v122_missing : Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v123_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns
    _v121_first _v123_second))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded (PSigma.snd _v119_right))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded (PSigma.fst _v119_right)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v6_largerRows
    _v7_largerInner _v8_largerColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_largerRows
    _v7_largerInner _v8_largerColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_largerRows _v7_largerInner
    _v8_largerColumns (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsIncluded _v12_row) _v57_index)))) (xmlSumElim% ((fun (_v124_left :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v7_largerInner)) => (xmlSumElim% ((fun (_v125_missing :
    Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v126_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (xmlSumElim% ((fun (_v127_missing : Unit) =>
    (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v128_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns
    _v126_first _v128_second))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v4_inner _v7_largerInner _v10_innerIncluded (PSigma.snd _v124_left))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded (PSigma.fst _v124_left)))))) ((fun (_v129_right : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_largerInner _v8_largerColumns)) => (xmlSumElim% ((fun (_v130_missing : Unit) => (xmlSumInl% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v131_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (xmlSumElim% ((fun (_v132_missing : Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v133_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns
    _v131_first _v133_second))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded (PSigma.snd _v129_right))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded (PSigma.fst _v129_right)))))) (_v113_endpoint)))) rfl (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v7_largerInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_largerInner _v8_largerColumns)) ((PSigma.mk
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded _v12_row) _v57_index))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence_left _v6_largerRows
    _v7_largerInner _v8_largerColumns (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F
    _v2_ring _v3_rows _v6_largerRows _v9_rowsIncluded _v12_row) _v57_index))) (xmlSumElim% ((fun (_v134_missing : Unit) =>
    (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v135_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumElim% ((fun (_v136_missing : Unit) =>
    (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v137_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns
    _v135_first _v137_second))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column)))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F
    _v2_ring _v4_inner _v7_largerInner _v10_innerIncluded _v57_index))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner _v8_largerColumns _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column))) (fun (_v138_endpoint : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput
    _v6_largerRows _v7_largerInner _v8_largerColumns)) => (@Eq (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)))) (xmlSumElim% ((fun (_v139_left : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows
    _v7_largerInner)) => (xmlSumElim% ((fun (_v140_missing : Unit) => (xmlSumInl% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v141_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (xmlSumElim% ((fun (_v142_missing : Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v143_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns
    _v141_first _v143_second))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v4_inner _v7_largerInner _v10_innerIncluded (PSigma.snd _v139_left))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded (PSigma.fst _v139_left)))))) ((fun (_v144_right : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_largerInner _v8_largerColumns)) => (xmlSumElim% ((fun (_v145_missing : Unit) => (xmlSumInl% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v146_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (xmlSumElim% ((fun (_v147_missing : Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v148_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns
    _v146_first _v148_second))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded (PSigma.snd _v144_right))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded (PSigma.fst _v144_right)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v6_largerRows
    _v7_largerInner _v8_largerColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_largerRows
    _v7_largerInner _v8_largerColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_largerRows _v7_largerInner
    _v8_largerColumns _v57_index (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded _v13_column))))) (xmlSumElim% ((fun (_v149_left :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v7_largerInner)) => (xmlSumElim% ((fun (_v150_missing :
    Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v151_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (xmlSumElim% ((fun (_v152_missing : Unit) =>
    (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v153_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns
    _v151_first _v153_second))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v4_inner _v7_largerInner _v10_innerIncluded (PSigma.snd _v149_left))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsIncluded (PSigma.fst _v149_left)))))) ((fun (_v154_right : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_largerInner _v8_largerColumns)) => (xmlSumElim% ((fun (_v155_missing : Unit) => (xmlSumInl% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v156_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (xmlSumElim% ((fun (_v157_missing : Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v158_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns
    _v156_first _v158_second))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded (PSigma.snd _v154_right))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded (PSigma.fst _v154_right)))))) (_v138_endpoint)))) rfl (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v7_largerInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_largerInner _v8_largerColumns)) ((PSigma.mk _v57_index
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns
    _v11_columnsIncluded _v13_column)))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence_right _v6_largerRows
    _v7_largerInner _v8_largerColumns _v57_index (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixInclude
    _v1_F _v2_ring _v5_columns _v8_largerColumns _v11_columnsIncluded _v13_column)))) (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) (_v12_row))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup_include _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsIncluded _v12_row)) (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns))
    (_v13_column)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup_include _v1_F _v2_ring
    _v5_columns _v8_largerColumns _v11_columnsIncluded _v13_column)) (xmlSumElim% ((fun (_v159_outside : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v160_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v161_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v161_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v161_index _v13_column))))
    _v160_index) _v15_exponents))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F
    _v2_ring _v4_inner _v7_largerInner _v10_innerIncluded _v57_index))) (xmlSumRec% ((fun (_v168_kept : (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)))) =>
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (xmlSumElim% ((fun (_v169_missing
    : Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v170_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (xmlSumElim% ((fun (_v171_missing : Unit) =>
    (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v172_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns
    _v170_first _v172_second))))) (_v168_kept)))) ((xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows)) (_v12_row))))) (inputImage _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (xmlSumElim% ((fun (_v173_missing : Unit) => (xmlSumInl% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) (Unit.unit)))) ((fun (_v174_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (xmlSumElim% ((fun (_v175_missing : Unit) => (xmlSumInl% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (Unit.unit)))) ((fun
    (_v176_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns
    _v174_first _v176_second))))) ((xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns))
    (_v13_column)))))) (_v168_kept)))) _v15_exponents) = (xmlSumElim% ((fun (_v177_outside : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v178_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v179_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v179_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v179_index _v13_column))))
    _v178_index) _v15_exponents))) (_v168_kept)))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefixLookup _v1_F _v2_ring _v4_inner _v7_largerInner
    _v10_innerIncluded _v57_index)) ((fun (_v162_missing : Unit) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v15_exponents) (fun (_v163_endpoint : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) _v15_exponents) _v163_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v164_endpoint : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) _v15_exponents)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v164_endpoint) _v15_exponents)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.monomialEqual
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.zeroMonomial (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns)) _v15_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v165_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v15_exponents) _v165_endpoint))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient_constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) _v15_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Bool.rec (fun (_v166_test : Bool) =>
    ((XMLPrimitives.ifThenElse _v166_test (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) rfl rfl (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.monomialEqual
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.zeroMonomial (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns)) _v15_exponents)))))) ((fun (_v167_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inner)) => rfl))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_inner (fun (_v180_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v181_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v181_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v181_index _v13_column))))
    _v180_index) _v15_exponents))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.prefix_sum _v1_F _v2_ring
    _v4_inner _v7_largerInner _v10_innerIncluded (fun (_v182_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v183_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v183_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v183_index _v13_column))))
    _v182_index) _v15_exponents)))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v4_inner (fun (_v184_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v184_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v184_index _v13_column)))))
    _v15_exponents) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v4_inner (fun (_v185_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v185_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v185_index _v13_column)))))
    _v15_exponents) (fun (_v186_endpoint : _v1_F) => (@Eq _v1_F _v186_endpoint
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v4_inner (fun (_v187_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v187_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v187_index _v13_column)))))
    _v15_exponents))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_inner (fun (_v188_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v189_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v189_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v189_index _v13_column))))
    _v188_index) _v15_exponents))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v4_inner (fun (_v190_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v12_row _v190_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v190_index _v13_column))))
    _v15_exponents))))

theorem paddingGate_polynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_oldVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_newVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_registers : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_lookup : (∀ (_v7_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)), (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_newVariables))))) (_v9_literals :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constants)) (_v10_oldRegisters :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_oldVariables) _v6_registers)) (_v11_newRegisters : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v5_newVariables) _v6_registers))
    (_v14_registerAgreement : ((∀ (_v12_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_registers)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v13_index))) (_v10_oldRegisters _v12_register)) (_v11_newRegisters _v12_register))) : Prop))
    (_v15_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v3_constants _v4_oldVariables _v6_registers)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v16_index))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gatePolynomial _v1_F _v2_ring
    _v3_constants _v4_oldVariables _v6_registers _v9_literals _v10_oldRegisters _v15_gate))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gatePolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables _v6_registers (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) =>
    (xmlSumElim% ((fun (_v18_zero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v19_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v19_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v17_index)))) _v11_newRegisters (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingGate
    _v3_constants _v4_oldVariables _v5_newVariables _v6_registers _v8_lookup _v15_gate)))) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.dttRec_Gate _v3_constants _v4_oldVariables _v6_registers (fun (_v20_gate
    : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v3_constants _v4_oldVariables _v6_registers)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v21_index))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gatePolynomial _v1_F _v2_ring
    _v3_constants _v4_oldVariables _v6_registers _v9_literals _v10_oldRegisters _v20_gate))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gatePolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables _v6_registers (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) =>
    (xmlSumElim% ((fun (_v23_zero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v24_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v24_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v22_index)))) _v11_newRegisters (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingGate
    _v3_constants _v4_oldVariables _v5_newVariables _v6_registers _v8_lookup _v20_gate))))) (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_constant _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v26_index))) (_v9_literals _v25_index))) (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v28_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    _v4_oldVariables _v27_index)) (inputImage _v1_F _v2_ring _v5_newVariables (_v8_lookup _v27_index))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gatePolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables _v6_registers (fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) =>
    (xmlSumElim% ((fun (_v30_zero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v31_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v31_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v29_index)))) _v11_newRegisters (PSigma.fst ((fun (_v33_typed : (PSigma (fun (_v32_gate :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_constants) _v5_newVariables _v6_registers)) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables _v6_registers _v32_gate) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => _v33_typed) (xmlSumElim% ((fun (_v34_unused : Unit) => (PSigma.mk
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_constants) _v5_newVariables _v6_registers) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_constants)) rfl)))
    ((fun (_v35_kept : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_newVariables)) => (PSigma.mk
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_constants) _v5_newVariables _v6_registers) _v35_kept) rfl))) ((_v8_lookup _v27_index))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_variable _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v36_index))) _v27_index) (xmlSumRec% ((fun (_v39_tag : (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_newVariables)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v5_newVariables (inputImage _v1_F _v2_ring
    _v5_newVariables _v39_tag) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gatePolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables _v6_registers (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) =>
    (xmlSumElim% ((fun (_v41_zero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v42_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v42_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v40_index)))) _v11_newRegisters (PSigma.fst ((fun (_v44_typed : (PSigma (fun (_v43_gate :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_constants) _v5_newVariables _v6_registers)) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables _v6_registers _v43_gate) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => _v44_typed) (xmlSumElim% ((fun (_v45_unused : Unit) => (PSigma.mk
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_constants) _v5_newVariables _v6_registers) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_constants)) rfl)))
    ((fun (_v46_kept : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_newVariables)) => (PSigma.mk
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_constants) _v5_newVariables _v6_registers) _v46_kept) rfl))) (_v39_tag)))))))) ((_v8_lookup _v27_index)) ((fun
    (_v37_unused : Unit) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) ((fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_newVariables)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v5_newVariables _v38_index))))))) (fun
    (_v47_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_registers)) => (fun (_v48_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_registers)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v49_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v49_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    _v4_oldVariables (_v10_oldRegisters _v47_left) (_v10_oldRegisters _v48_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v50_index))) (_v10_oldRegisters _v47_left))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v51_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v51_index))) (_v10_oldRegisters _v48_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v5_newVariables (_v11_newRegisters _v47_left)
    (_v11_newRegisters _v48_right)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_add _v1_F _v2_ring
    _v4_oldVariables _v5_newVariables (fun (_v52_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) =>
    (inputImage _v1_F _v2_ring _v5_newVariables (_v8_lookup _v52_index))) (_v10_oldRegisters _v47_left) (_v10_oldRegisters
    _v48_right)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_congr _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v53_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v53_index))) (_v10_oldRegisters _v47_left)) (_v11_newRegisters _v47_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v54_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v54_index))) (_v10_oldRegisters _v48_right)) (_v11_newRegisters _v48_right)
    (_v14_registerAgreement _v47_left) (_v14_registerAgreement _v48_right))))) (fun (_v55_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_registers)) => (fun (_v56_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_registers)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v57_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v57_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    _v4_oldVariables (_v10_oldRegisters _v55_left) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v4_oldVariables (_v10_oldRegisters _v56_right)))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    _v5_newVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables
    _v5_newVariables (fun (_v58_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F
    _v2_ring _v5_newVariables (_v8_lookup _v58_index))) (_v10_oldRegisters _v55_left))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v59_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v59_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v4_oldVariables (_v10_oldRegisters _v56_right)))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    _v5_newVariables (_v11_newRegisters _v55_left) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v5_newVariables (_v11_newRegisters _v56_right))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_add _v1_F
    _v2_ring _v4_oldVariables _v5_newVariables (fun (_v60_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_oldVariables)) => (inputImage _v1_F _v2_ring _v5_newVariables (_v8_lookup _v60_index))) (_v10_oldRegisters _v55_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_oldVariables (_v10_oldRegisters _v56_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_congr _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v61_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v61_index))) (_v10_oldRegisters _v55_left)) (_v11_newRegisters _v55_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v62_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v62_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v4_oldVariables (_v10_oldRegisters _v56_right))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v5_newVariables (_v11_newRegisters _v56_right)) (_v14_registerAgreement _v55_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v63_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v63_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v4_oldVariables (_v10_oldRegisters _v56_right))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v5_newVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables
    _v5_newVariables (fun (_v64_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F
    _v2_ring _v5_newVariables (_v8_lookup _v64_index))) (_v10_oldRegisters _v56_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v5_newVariables (_v11_newRegisters _v56_right))
    (substitute_neg _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun (_v65_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring _v5_newVariables
    (_v8_lookup _v65_index))) (_v10_oldRegisters _v56_right)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg_congr _v1_F
    _v2_ring _v5_newVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables
    _v5_newVariables (fun (_v66_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F
    _v2_ring _v5_newVariables (_v8_lookup _v66_index))) (_v10_oldRegisters _v56_right)) (_v11_newRegisters _v56_right)
    (_v14_registerAgreement _v56_right))))))) (fun (_v67_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_registers))
    => (fun (_v68_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_registers)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v69_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v69_index))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    _v4_oldVariables (_v10_oldRegisters _v67_left) (_v10_oldRegisters _v68_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v70_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v70_index))) (_v10_oldRegisters _v67_left))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v71_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v71_index))) (_v10_oldRegisters _v68_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v5_newVariables (_v11_newRegisters _v67_left)
    (_v11_newRegisters _v68_right)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_mul _v1_F _v2_ring
    _v4_oldVariables _v5_newVariables (fun (_v72_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) =>
    (inputImage _v1_F _v2_ring _v5_newVariables (_v8_lookup _v72_index))) (_v10_oldRegisters _v67_left) (_v10_oldRegisters
    _v68_right)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v73_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v73_index))) (_v10_oldRegisters _v67_left)) (_v11_newRegisters _v67_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v74_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v74_index))) (_v10_oldRegisters _v68_right)) (_v11_newRegisters _v68_right)
    (_v14_registerAgreement _v67_left) (_v14_registerAgreement _v68_right))))) _v15_gate)

theorem paddingProgram_polynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_oldVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_newVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_registers : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_lookup : (∀ (_v7_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)), (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_newVariables))))) (_v9_literals :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constants)) (_v10_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_oldVariables _v6_registers)) : ((∀
    (_v11_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_registers)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v12_index))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_oldVariables _v6_registers _v9_literals _v10_program) _v11_register))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables _v6_registers (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) =>
    (xmlSumElim% ((fun (_v14_zero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v15_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v15_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v13_index)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingProgram _v3_constants
    _v4_oldVariables _v5_newVariables _v6_registers _v8_lookup _v10_program))) _v11_register))) : Prop) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.rec _v3_constants _v4_oldVariables (fun (_v16_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v17_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_oldVariables _v16_count)) => ((∀
    (_v18_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_count)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v19_index))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_oldVariables _v16_count _v9_literals _v17_program) _v18_register))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables _v16_count (fun (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) =>
    (xmlSumElim% ((fun (_v21_zero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v22_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v22_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v20_index)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingProgram _v3_constants
    _v4_oldVariables _v5_newVariables _v16_count _v8_lookup _v17_program))) _v18_register))) : Prop)) (fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq
    _v1_F _v2_ring _v5_newVariables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    _v4_oldVariables _v5_newVariables (fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) =>
    (inputImage _v1_F _v2_ring _v5_newVariables (_v8_lookup _v24_index)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_oldVariables
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_literals
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v3_constants _v4_oldVariables)) _v23_index))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) => (xmlSumElim% ((fun (_v26_zero : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v27_constant :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v27_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v25_index)))) (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables)) _v23_index)) _v23_index)) (fun
    (_v28_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v29_previous :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_oldVariables _v28_count)) => (fun
    (_v30_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v3_constants _v4_oldVariables _v28_count)) => (fun
    (_v36_agreement : ((∀ (_v31_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_count)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v32_index))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_oldVariables _v28_count _v9_literals _v29_previous) _v31_register))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables _v28_count (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) =>
    (xmlSumElim% ((fun (_v34_zero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v35_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v35_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v33_index)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingProgram _v3_constants
    _v4_oldVariables _v5_newVariables _v28_count _v8_lookup _v29_previous))) _v31_register))) : Prop)) => (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_count))) =>
    (xmlSumElim% ((fun (_v38_first : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_count) = _v37_index)) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_count)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v28_count) (fun (_v39_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_count))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v40_index))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_oldVariables (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_count) _v9_literals
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v3_constants _v4_oldVariables) _v28_count
    _v29_previous _v30_gate)) _v39_endpoint)) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_count) (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) =>
    (xmlSumElim% ((fun (_v42_zero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v43_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v43_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v41_index)))) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables) _v28_count (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingProgram _v3_constants _v4_oldVariables
    _v5_newVariables _v28_count _v8_lookup _v29_previous)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingGate _v3_constants _v4_oldVariables
    _v5_newVariables _v28_count _v8_lookup _v30_gate)))) _v39_endpoint))) (paddingGate_polynomial _v1_F _v2_ring _v3_constants
    _v4_oldVariables _v5_newVariables _v28_count _v8_lookup _v9_literals
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_oldVariables
    _v28_count _v9_literals _v29_previous) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables _v28_count (fun (_v44_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) =>
    (xmlSumElim% ((fun (_v45_zero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v46_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v46_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v44_index)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingProgram _v3_constants
    _v4_oldVariables _v5_newVariables _v28_count _v8_lookup _v29_previous))) _v36_agreement _v30_gate) _v37_index _v38_first)))
    ((fun (_v48_tail : (PSigma (fun (_v47_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_count)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_count _v47_previous) = _v37_index)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_count))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v28_count (PSigma.fst _v48_tail)) (fun (_v49_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_count))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v4_oldVariables _v5_newVariables (fun
    (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_oldVariables)) => (inputImage _v1_F _v2_ring
    _v5_newVariables (_v8_lookup _v50_index))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_oldVariables (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_count) _v9_literals
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v3_constants _v4_oldVariables) _v28_count
    _v29_previous _v30_gate)) _v49_endpoint)) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_count) (fun (_v51_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants))) =>
    (xmlSumElim% ((fun (_v52_zero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v53_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (_v9_literals _v53_constant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants)
    _v51_index)))) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_constants) _v5_newVariables) _v28_count (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingProgram _v3_constants _v4_oldVariables
    _v5_newVariables _v28_count _v8_lookup _v29_previous)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingGate _v3_constants _v4_oldVariables
    _v5_newVariables _v28_count _v8_lookup _v30_gate)))) _v49_endpoint))) (_v36_agreement (PSigma.fst _v48_tail)) _v37_index
    (PSigma.snd _v48_tail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v28_count _v37_index))))))))
    _v6_registers _v10_program)

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.PaddingPolynomials

end
