import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockContractions
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity

theorem moveRankSumInside (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_left :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_values
    : (∀ (_v7_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)), (∀ (_v8_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)), (∀ (_v9_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)), (∀ (_v10_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)), _v1_F))))) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rank (fun (_v12_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_depth (fun (_v13_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_left (fun (_v14_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_right (fun (_v15_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values
    _v12_term _v13_innerIndex _v14_leftIndex _v15_rightIndex))))))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_depth (fun (_v16_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_left (fun (_v17_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_right (fun (_v18_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rank (fun (_v19_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (_v11_values _v19_term _v16_innerIndex _v17_leftIndex
    _v18_rightIndex)))))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_depth (fun (_v20_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_left (fun (_v21_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rank (fun (_v22_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_right (fun (_v23_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values
    _v22_term _v20_innerIndex _v21_leftIndex _v23_rightIndex))))))))) (fun (_v24_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rank (fun (_v25_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_depth (fun (_v26_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_left (fun (_v27_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_right (fun (_v28_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values
    _v25_term _v26_innerIndex _v27_leftIndex _v28_rightIndex))))))))) _v24_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_depth (fun (_v29_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rank (fun (_v30_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_left (fun (_v31_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_right (fun (_v32_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values
    _v30_term _v29_innerIndex _v31_leftIndex _v32_rightIndex))))))))) (fun (_v33_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rank (fun (_v34_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_depth (fun (_v35_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_left (fun (_v36_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_right (fun (_v37_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values
    _v34_term _v35_innerIndex _v36_leftIndex _v37_rightIndex))))))))) _v33_nextValue))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring _v3_rank _v4_depth (fun (_v38_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (fun (_v39_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_left (fun (_v40_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_right (fun (_v41_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values _v38_term _v39_innerIndex _v40_leftIndex
    _v41_rightIndex)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_depth (fun (_v42_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_left (fun (_v43_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rank (fun (_v44_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_right (fun (_v45_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values
    _v44_term _v42_innerIndex _v43_leftIndex _v45_rightIndex))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr
    _v1_F _v2_ring _v4_depth (fun (_v46_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rank (fun (_v47_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_left (fun (_v48_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_right (fun (_v49_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values _v47_term _v46_innerIndex _v48_leftIndex
    _v49_rightIndex)))))))) (fun (_v50_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_left (fun (_v51_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rank (fun (_v52_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_right (fun (_v53_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values _v52_term _v50_innerIndex _v51_leftIndex
    _v53_rightIndex)))))))) (fun (_v54_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring _v3_rank _v5_left (fun (_v55_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (fun (_v56_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_right (fun (_v57_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values
    _v55_term _v54_innerIndex _v56_leftIndex _v57_rightIndex))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_depth (fun (_v58_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_left (fun (_v59_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_right (fun (_v60_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rank (fun (_v61_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (_v11_values _v61_term _v58_innerIndex _v59_leftIndex
    _v60_rightIndex))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v4_depth (fun
    (_v62_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_left (fun (_v63_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rank (fun (_v64_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_right (fun (_v65_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values _v64_term _v62_innerIndex _v63_leftIndex
    _v65_rightIndex)))))))) (fun (_v66_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_left (fun (_v67_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v6_right (fun (_v68_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rank (fun (_v69_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (_v11_values _v69_term _v66_innerIndex _v67_leftIndex
    _v68_rightIndex)))))))) (fun (_v70_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v5_left (fun (_v71_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rank (fun (_v72_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_right (fun (_v73_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values _v72_term _v70_innerIndex _v71_leftIndex
    _v73_rightIndex)))))) (fun (_v74_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_left)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v6_right (fun (_v75_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rank (fun (_v76_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (_v11_values _v76_term
    _v70_innerIndex _v74_leftIndex _v75_rightIndex)))))) (fun (_v77_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_left)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring _v3_rank _v6_right (fun (_v78_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rank)) => (fun (_v79_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_right)) => (_v11_values _v78_term _v70_innerIndex _v77_leftIndex
    _v79_rightIndex)))))))))

def weightedLinearPolynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_terms :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_weights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v4_terms)) (_v6_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables) _v4_terms)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables) :=
  (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_terms (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_terms)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v5_weights _v7_index)) (_v6_values _v7_index))))

def rankContribution (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v4_rows _v6_columns _v5_inner _v7_rank)) (_v10_output : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_rows
    _v6_columns)) (_v13_leftValues : (∀ (_v11_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)), (∀
    (_v12_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_rows _v5_inner)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)))) (_v16_rightValues : (∀
    (_v14_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)), (∀ (_v15_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v6_columns)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)))) (_v17_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F _v3_variables) :=
  (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables ((PSigma.fst (PSigma.snd
    (PSigma.snd _v9_decomposition))) _v17_term _v10_output)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F
    _v2_ring _v3_variables _v8_depth (fun (_v18_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v19_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v19_leftIndex))) (fun (_v20_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) => (_v13_leftValues _v18_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v20_leftIndex))))
    (weightedLinearPolynomial _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner
    _v6_columns) (fun (_v21_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v21_rightIndex))) (fun (_v22_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (_v16_rightValues _v18_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v22_rightIndex))))))))

theorem weightedLinearProductCoefficient (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_leftCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_rightCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_leftWeights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_leftCount)) (_v7_rightWeights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_rightCount)) (_v8_leftValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) _v4_leftCount)) (_v9_rightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables) _v5_rightCount)) (_v10_scale : _v1_F)
    (_v11_coefficient : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v3_variables)) :
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring
    _v3_variables _v4_leftCount _v6_leftWeights _v8_leftValues) (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    _v5_rightCount _v7_rightWeights _v9_rightValues))) _v11_coefficient) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_leftCount (fun (_v12_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun (_v13_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_leftWeights _v12_leftIndex) (_v7_rightWeights
    _v13_rightIndex)) _v10_scale) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v8_leftValues _v12_leftIndex)
    (_v9_rightValues _v13_rightIndex)) _v11_coefficient))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_leftCount (fun (_v14_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v15_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v16_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v17_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v17_leftIndex)) (_v8_leftValues _v17_leftIndex))) _v15_leftIndex) ((fun (_v18_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v18_rightIndex)) (_v9_rightValues _v18_rightIndex))) _v16_rightIndex)))))) _v14_leftIndex)
    _v11_coefficient))) (fun (_v19_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring
    _v3_variables _v4_leftCount _v6_leftWeights _v8_leftValues) (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    _v5_rightCount _v7_rightWeights _v9_rightValues))) _v11_coefficient) _v19_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v20_leftIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v21_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v22_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v22_leftIndex)) (_v8_leftValues _v22_leftIndex))) _v20_leftIndex) ((fun (_v23_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v23_rightIndex)) (_v9_rightValues _v23_rightIndex))) _v21_rightIndex))))))) _v11_coefficient) (fun
    (_v24_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring
    _v3_variables _v4_leftCount _v6_leftWeights _v8_leftValues) (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    _v5_rightCount _v7_rightWeights _v9_rightValues))) _v11_coefficient) _v24_nextValue))
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring
    _v3_variables _v4_leftCount _v6_leftWeights _v8_leftValues) (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    _v5_rightCount _v7_rightWeights _v9_rightValues))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v25_leftIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v26_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v27_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v27_leftIndex)) (_v8_leftValues _v27_leftIndex))) _v25_leftIndex) ((fun (_v28_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v28_rightIndex)) (_v9_rightValues _v28_rightIndex))) _v26_rightIndex)))))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v29_leftIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v30_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v31_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v31_leftIndex)) (_v8_leftValues _v31_leftIndex))) _v29_leftIndex) ((fun (_v32_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v32_rightIndex)) (_v9_rightValues _v32_rightIndex))) _v30_rightIndex)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring
    _v3_variables _v4_leftCount _v6_leftWeights _v8_leftValues) (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    _v5_rightCount _v7_rightWeights _v9_rightValues)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F
    _v2_ring _v3_variables _v4_leftCount (fun (_v33_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount))
    => (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v34_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v35_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v35_leftIndex)) (_v8_leftValues _v35_leftIndex))) _v33_leftIndex) ((fun (_v36_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v36_rightIndex)) (_v9_rightValues _v36_rightIndex))) _v34_rightIndex))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPolynomialAlgebra.multiplyPolynomialSums _v1_F _v2_ring
    _v3_variables _v4_leftCount _v5_rightCount (fun (_v37_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables (_v6_leftWeights _v37_leftIndex))
    (_v8_leftValues _v37_leftIndex))) (fun (_v38_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables (_v7_rightWeights _v38_rightIndex))
    (_v9_rightValues _v38_rightIndex))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v39_leftIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v40_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v41_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v41_leftIndex)) (_v8_leftValues _v41_leftIndex))) _v39_leftIndex) ((fun (_v42_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v42_rightIndex)) (_v9_rightValues _v42_rightIndex))) _v40_rightIndex)))))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v43_leftIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale) ((fun (_v44_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v45_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v46_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v46_leftIndex)) (_v8_leftValues _v46_leftIndex))) _v44_leftIndex) ((fun (_v47_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v47_rightIndex)) (_v9_rightValues _v47_rightIndex))) _v45_rightIndex))))) _v43_leftIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_leftCount (fun (_v48_leftIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v49_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v50_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v50_leftIndex)) (_v8_leftValues _v50_leftIndex))) _v48_leftIndex) ((fun (_v51_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v51_rightIndex)) (_v9_rightValues _v51_rightIndex))) _v49_rightIndex)))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPolynomialAlgebra.multiplyPolynomialSum _v1_F _v2_ring
    _v3_variables _v4_leftCount (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    _v10_scale) (fun (_v52_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v53_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v54_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v54_leftIndex)) (_v8_leftValues _v54_leftIndex))) _v52_leftIndex) ((fun (_v55_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v55_rightIndex)) (_v9_rightValues _v55_rightIndex))) _v53_rightIndex))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.polynomialSumCongr _v1_F _v2_ring _v3_variables
    _v4_leftCount (fun (_v56_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale) ((fun (_v57_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v58_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v59_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v59_leftIndex)) (_v8_leftValues _v59_leftIndex))) _v57_leftIndex) ((fun (_v60_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v60_rightIndex)) (_v9_rightValues _v60_rightIndex))) _v58_rightIndex))))) _v56_leftIndex))) (fun
    (_v61_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v62_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v63_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v63_leftIndex)) (_v8_leftValues _v63_leftIndex))) _v61_leftIndex) ((fun (_v64_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v64_rightIndex)) (_v9_rightValues _v64_rightIndex))) _v62_rightIndex)))))) (fun (_v65_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPolynomialAlgebra.multiplyPolynomialSum _v1_F _v2_ring
    _v3_variables _v5_rightCount (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    _v10_scale) (fun (_v66_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v67_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v67_leftIndex)) (_v8_leftValues _v67_leftIndex))) _v65_leftIndex) ((fun (_v68_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v68_rightIndex)) (_v9_rightValues _v68_rightIndex))) _v66_rightIndex)))))))) _v11_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_leftCount (fun (_v69_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v70_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v71_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v72_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v72_leftIndex)) (_v8_leftValues _v72_leftIndex))) _v70_leftIndex) ((fun (_v73_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v73_rightIndex)) (_v9_rightValues _v73_rightIndex))) _v71_rightIndex)))))) _v69_leftIndex)
    _v11_coefficient))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring _v3_variables
    _v4_leftCount (fun (_v74_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v75_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v76_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v76_leftIndex)) (_v8_leftValues _v76_leftIndex))) _v74_leftIndex) ((fun (_v77_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v77_rightIndex)) (_v9_rightValues _v77_rightIndex))) _v75_rightIndex)))))) _v11_coefficient))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_leftCount (fun (_v78_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v5_rightCount (fun (_v79_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_leftWeights _v78_leftIndex)
    (_v7_rightWeights _v79_rightIndex)) _v10_scale) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v8_leftValues
    _v78_leftIndex) (_v9_rightValues _v79_rightIndex)) _v11_coefficient))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v4_leftCount (fun (_v80_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v81_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v82_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v83_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v83_leftIndex)) (_v8_leftValues _v83_leftIndex))) _v81_leftIndex) ((fun (_v84_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v84_rightIndex)) (_v9_rightValues _v84_rightIndex))) _v82_rightIndex)))))) _v80_leftIndex)
    _v11_coefficient)) (fun (_v85_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun (_v86_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_leftWeights _v85_leftIndex) (_v7_rightWeights
    _v86_rightIndex)) _v10_scale) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v8_leftValues _v85_leftIndex)
    (_v9_rightValues _v86_rightIndex)) _v11_coefficient))))) (fun (_v87_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun (_v88_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v89_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v89_leftIndex)) (_v8_leftValues _v89_leftIndex))) _v87_leftIndex) ((fun (_v90_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v90_rightIndex)) (_v9_rightValues _v90_rightIndex))) _v88_rightIndex))) _v11_coefficient))) (fun
    (_v91_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables ((fun (_v92_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_rightCount (fun
    (_v93_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v94_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v94_leftIndex)) (_v8_leftValues _v94_leftIndex))) _v92_leftIndex) ((fun (_v95_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v95_rightIndex)) (_v9_rightValues _v95_rightIndex))) _v93_rightIndex)))))) _v87_leftIndex)
    _v11_coefficient) _v91_nextValue)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring
    _v3_variables _v5_rightCount (fun (_v96_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v97_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v97_leftIndex)) (_v8_leftValues _v97_leftIndex))) _v87_leftIndex) ((fun (_v98_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v98_rightIndex)) (_v9_rightValues _v98_rightIndex))) _v96_rightIndex)))) _v11_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_rightCount (fun (_v99_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_leftWeights _v87_leftIndex) (_v7_rightWeights
    _v99_rightIndex)) _v10_scale) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v8_leftValues _v87_leftIndex)
    (_v9_rightValues _v99_rightIndex)) _v11_coefficient)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring _v5_rightCount (fun (_v100_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables _v10_scale)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v101_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_leftCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v6_leftWeights _v101_leftIndex)) (_v8_leftValues _v101_leftIndex))) _v87_leftIndex) ((fun (_v102_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (_v7_rightWeights _v102_rightIndex)) (_v9_rightValues _v102_rightIndex))) _v100_rightIndex))) _v11_coefficient)) (fun
    (_v103_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_leftWeights _v87_leftIndex)
    (_v7_rightWeights _v103_rightIndex)) _v10_scale) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v8_leftValues
    _v87_leftIndex) (_v9_rightValues _v103_rightIndex)) _v11_coefficient))) (fun (_v104_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_rightCount)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPolynomialAlgebra.weightedProductCoefficient _v1_F _v2_ring
    _v3_variables (_v6_leftWeights _v87_leftIndex) (_v7_rightWeights _v104_rightIndex) _v10_scale (_v8_leftValues _v87_leftIndex)
    (_v9_rightValues _v104_rightIndex) _v11_coefficient)))))))

theorem rankContributionCoefficient (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner _v7_rank)) (_v10_output : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_rows _v6_columns))
    (_v13_leftValues : (∀ (_v11_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)), (∀ (_v12_leftPosition
    : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_rows _v5_inner)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)))) (_v16_rightValues : (∀
    (_v14_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)), (∀ (_v15_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v6_columns)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)))) (_v17_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) (_v18_coefficient :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v3_variables)) :
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (rankContribution _v1_F
    _v2_ring _v3_variables _v4_rows _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues
    _v16_rightValues _v17_term) _v18_coefficient) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth
    (fun (_v19_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows
    _v5_inner) (fun (_v20_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v21_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v22_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v22_leftIndex))) _v20_leftIndex) ((fun (_v23_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v23_rightIndex))) _v21_rightIndex)) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v17_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v24_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (_v13_leftValues _v19_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v24_leftIndex))) _v20_leftIndex) ((fun (_v25_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (_v16_rightValues _v19_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v25_rightIndex))) _v21_rightIndex))
    _v18_coefficient))))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v26_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables ((PSigma.fst (PSigma.snd
    (PSigma.snd _v9_decomposition))) _v17_term _v10_output)) ((fun (_v27_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v28_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v28_leftIndex))) (fun (_v29_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) => (_v13_leftValues _v27_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v29_leftIndex))))
    (weightedLinearPolynomial _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner
    _v6_columns) (fun (_v30_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v30_rightIndex))) (fun (_v31_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (_v16_rightValues _v27_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v31_rightIndex)))))) _v26_depthIndex))
    _v18_coefficient))) (fun (_v32_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (rankContribution _v1_F _v2_ring
    _v3_variables _v4_rows _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues
    _v17_term) _v18_coefficient) _v32_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v8_depth (fun (_v33_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v17_term _v10_output)) ((fun (_v34_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v35_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v35_leftIndex))) (fun (_v36_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) => (_v13_leftValues _v34_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v36_leftIndex))))
    (weightedLinearPolynomial _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner
    _v6_columns) (fun (_v37_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v37_rightIndex))) (fun (_v38_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (_v16_rightValues _v34_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v38_rightIndex))))))
    _v33_depthIndex)))) _v18_coefficient) (fun (_v39_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (rankContribution _v1_F _v2_ring
    _v3_variables _v4_rows _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues
    _v17_term) _v18_coefficient) _v39_nextValue))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPolynomialAlgebra.multiplyPolynomialSum _v1_F _v2_ring
    _v3_variables _v8_depth (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v17_term _v10_output)) (fun (_v40_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v41_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v41_leftIndex))) (fun (_v42_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) => (_v13_leftValues _v40_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v42_leftIndex))))
    (weightedLinearPolynomial _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner
    _v6_columns) (fun (_v43_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v43_rightIndex))) (fun (_v44_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (_v16_rightValues _v40_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v44_rightIndex))))))) _v18_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v45_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables ((PSigma.fst (PSigma.snd
    (PSigma.snd _v9_decomposition))) _v17_term _v10_output)) ((fun (_v46_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v47_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v47_leftIndex))) (fun (_v48_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) => (_v13_leftValues _v46_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v48_leftIndex))))
    (weightedLinearPolynomial _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner
    _v6_columns) (fun (_v49_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v49_rightIndex))) (fun (_v50_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (_v16_rightValues _v46_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v50_rightIndex)))))) _v45_depthIndex))
    _v18_coefficient))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring _v3_variables
    _v8_depth (fun (_v51_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables ((PSigma.fst (PSigma.snd
    (PSigma.snd _v9_decomposition))) _v17_term _v10_output)) ((fun (_v52_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v53_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v53_leftIndex))) (fun (_v54_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) => (_v13_leftValues _v52_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v54_leftIndex))))
    (weightedLinearPolynomial _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner
    _v6_columns) (fun (_v55_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v55_rightIndex))) (fun (_v56_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (_v16_rightValues _v52_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v56_rightIndex)))))) _v51_depthIndex)))
    _v18_coefficient)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v57_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v58_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v59_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v60_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v60_leftIndex))) _v58_leftIndex) ((fun (_v61_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v61_rightIndex))) _v59_rightIndex)) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v17_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v62_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (_v13_leftValues _v57_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v62_leftIndex))) _v58_leftIndex) ((fun (_v63_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (_v16_rightValues _v57_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v63_rightIndex))) _v59_rightIndex))
    _v18_coefficient)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v8_depth (fun
    (_v64_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables ((PSigma.fst (PSigma.snd
    (PSigma.snd _v9_decomposition))) _v17_term _v10_output)) ((fun (_v65_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (weightedLinearPolynomial _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v66_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v66_leftIndex))) (fun (_v67_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) => (_v13_leftValues _v65_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v67_leftIndex))))
    (weightedLinearPolynomial _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner
    _v6_columns) (fun (_v68_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v68_rightIndex))) (fun (_v69_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (_v16_rightValues _v65_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v69_rightIndex)))))) _v64_depthIndex))
    _v18_coefficient)) (fun (_v70_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows
    _v5_inner) (fun (_v71_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v72_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v73_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v73_leftIndex))) _v71_leftIndex) ((fun (_v74_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v74_rightIndex))) _v72_rightIndex)) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v17_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables ((fun (_v75_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (_v13_leftValues _v70_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v75_leftIndex))) _v71_leftIndex) ((fun (_v76_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (_v16_rightValues _v70_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v76_rightIndex))) _v72_rightIndex))
    _v18_coefficient))))))) (fun (_v77_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (weightedLinearProductCoefficient _v1_F _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows
    _v5_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns) (fun (_v78_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    ((PSigma.fst _v9_decomposition) _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v78_leftIndex))) (fun (_v79_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => ((PSigma.fst (PSigma.snd _v9_decomposition))
    _v17_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v79_rightIndex))) (fun (_v80_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) => (_v13_leftValues _v77_depthIndex ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v80_leftIndex))) (fun (_v81_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns)))
    => (_v16_rightValues _v77_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v81_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v17_term _v10_output)
    _v18_coefficient))))

theorem evaluateRankBlockPolynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner _v7_rank)) (_v10_output : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_rows _v6_columns))
    (_v13_leftValues : (∀ (_v11_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)), (∀ (_v12_leftPosition
    : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_rows _v5_inner)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)))) (_v16_rightValues : (∀
    (_v14_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)), (∀ (_v15_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v6_columns)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)))) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v7_rank (fun (_v17_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rankContribution _v1_F _v2_ring _v3_variables _v4_rows
    _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues _v17_term)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v8_depth (fun (_v18_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v19_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v18_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v19_innerIndex))
    (_v16_rightValues _v18_depthIndex (PSigma.mk _v19_innerIndex (PSigma.snd _v10_output))))))))) :=
  (fun (_v20_coefficient : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v3_variables)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v21_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v22_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v23_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v22_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v23_innerIndex))
    (_v16_rightValues _v22_depthIndex (PSigma.mk _v23_innerIndex (PSigma.snd _v10_output))))))) _v21_depthIndex)
    _v20_coefficient))) (fun (_v24_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v7_rank (fun (_v25_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rankContribution _v1_F _v2_ring _v3_variables _v4_rows
    _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues _v25_term)))
    _v20_coefficient) _v24_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v8_depth (fun (_v26_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_inner (fun (_v27_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v26_depthIndex
    (PSigma.mk (PSigma.fst _v10_output) _v27_innerIndex)) (_v16_rightValues _v26_depthIndex (PSigma.mk _v27_innerIndex (PSigma.snd
    _v10_output)))) _v20_coefficient))))) (fun (_v28_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v7_rank (fun (_v29_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rankContribution _v1_F _v2_ring _v3_variables _v4_rows
    _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues _v29_term)))
    _v20_coefficient) _v28_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v8_depth (fun (_v30_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows
    _v5_inner) (fun (_v31_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v32_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v31_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v32_rightIndex)
    _v10_output) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v30_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v31_leftIndex))
    (_v16_rightValues _v30_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v32_rightIndex))) _v20_coefficient)))))))) (fun (_v33_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v7_rank (fun (_v34_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rankContribution _v1_F _v2_ring _v3_variables _v4_rows
    _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues _v34_term)))
    _v20_coefficient) _v33_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v8_depth (fun (_v35_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows
    _v5_inner) (fun (_v36_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v37_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_rank (fun (_v38_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v38_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v36_leftIndex)) ((PSigma.fst (PSigma.snd
    _v9_decomposition)) _v38_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v37_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v38_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v35_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v36_leftIndex))
    (_v16_rightValues _v35_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v37_rightIndex))) _v20_coefficient)))))))))) (fun (_v39_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v7_rank (fun (_v40_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rankContribution _v1_F _v2_ring _v3_variables _v4_rows
    _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues _v40_term)))
    _v20_coefficient) _v39_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v7_rank (fun (_v41_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v42_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v43_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v44_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v41_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v43_leftIndex)) ((PSigma.fst
    (PSigma.snd _v9_decomposition)) _v41_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v44_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v41_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v42_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v43_leftIndex))
    (_v16_rightValues _v42_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v44_rightIndex))) _v20_coefficient)))))))))) (fun (_v45_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v7_rank (fun (_v46_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rankContribution _v1_F _v2_ring _v3_variables _v4_rows
    _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues _v46_term)))
    _v20_coefficient) _v45_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v7_rank (fun (_v47_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v48_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rankContribution _v1_F _v2_ring _v3_variables _v4_rows
    _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues _v48_term)) _v47_term)
    _v20_coefficient))) (fun (_v49_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v7_rank (fun (_v50_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rankContribution _v1_F _v2_ring _v3_variables _v4_rows
    _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues _v50_term)))
    _v20_coefficient) _v49_nextValue)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring
    _v3_variables _v7_rank (fun (_v51_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rankContribution
    _v1_F _v2_ring _v3_variables _v4_rows _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues
    _v16_rightValues _v51_term)) _v20_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_rank
    (fun (_v52_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v53_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v54_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v55_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v52_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v54_leftIndex)) ((PSigma.fst
    (PSigma.snd _v9_decomposition)) _v52_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v55_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v52_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v53_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v54_leftIndex))
    (_v16_rightValues _v53_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v55_rightIndex))) _v20_coefficient)))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring _v7_rank (fun (_v56_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v57_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rankContribution _v1_F _v2_ring _v3_variables _v4_rows
    _v5_inner _v6_columns _v7_rank _v8_depth _v9_decomposition _v10_output _v13_leftValues _v16_rightValues _v57_term)) _v56_term)
    _v20_coefficient)) (fun (_v58_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v59_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v60_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v61_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v58_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v60_leftIndex)) ((PSigma.fst
    (PSigma.snd _v9_decomposition)) _v58_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v61_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v58_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v59_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v60_leftIndex))
    (_v16_rightValues _v59_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v61_rightIndex))) _v20_coefficient))))))))) (fun (_v62_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_rank)) => (rankContributionCoefficient _v1_F _v2_ring _v3_variables _v4_rows _v5_inner _v6_columns _v7_rank _v8_depth
    _v9_decomposition _v10_output _v13_leftValues _v16_rightValues _v62_term _v20_coefficient))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v63_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v64_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v65_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_rank (fun (_v66_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v66_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v64_leftIndex)) ((PSigma.fst (PSigma.snd
    _v9_decomposition)) _v66_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v65_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v66_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v63_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v64_leftIndex))
    (_v16_rightValues _v63_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v65_rightIndex))) _v20_coefficient)))))))))) (moveRankSumInside _v1_F _v2_ring _v7_rank _v8_depth
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v67_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (fun (_v68_depthIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (fun (_v69_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (fun (_v70_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.fst _v9_decomposition) _v67_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_rows _v5_inner)) _v69_leftIndex)) ((PSigma.fst (PSigma.snd _v9_decomposition)) _v67_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v70_rightIndex))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v9_decomposition))) _v67_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v68_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v69_leftIndex))
    (_v16_rightValues _v68_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v70_rightIndex))) _v20_coefficient)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v8_depth (fun (_v71_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows
    _v5_inner) (fun (_v72_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v73_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v72_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v73_rightIndex)
    _v10_output) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v71_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v72_leftIndex))
    (_v16_rightValues _v71_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v73_rightIndex))) _v20_coefficient)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring _v8_depth (fun (_v74_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows
    _v5_inner) (fun (_v75_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v76_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_rank (fun (_v77_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v77_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v75_leftIndex)) ((PSigma.fst (PSigma.snd
    _v9_decomposition)) _v77_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v76_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v77_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v74_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v75_leftIndex))
    (_v16_rightValues _v74_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v76_rightIndex))) _v20_coefficient))))))))) (fun (_v78_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v79_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v80_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v79_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v80_rightIndex)
    _v10_output) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v78_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v79_leftIndex))
    (_v16_rightValues _v78_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v80_rightIndex))) _v20_coefficient))))))) (fun (_v81_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner) (fun (_v82_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v83_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_rank (fun (_v84_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v84_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v82_leftIndex)) ((PSigma.fst (PSigma.snd
    _v9_decomposition)) _v84_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v83_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v84_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v82_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v83_rightIndex))) _v20_coefficient))))))) (fun (_v85_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v86_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v85_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v86_rightIndex)
    _v10_output) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v85_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v86_rightIndex))) _v20_coefficient))))) (fun (_v87_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v88_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_rank (fun (_v89_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v89_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex)) ((PSigma.fst (PSigma.snd
    _v9_decomposition)) _v89_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v88_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v89_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v88_rightIndex))) _v20_coefficient))))) (fun (_v90_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v90_rightIndex)
    _v10_output) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v90_rightIndex))) _v20_coefficient))) (fun (_v91_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v7_rank (fun (_v92_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.fst _v9_decomposition) _v92_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_rows _v5_inner)) _v87_leftIndex)) ((PSigma.fst (PSigma.snd _v9_decomposition)) _v92_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v91_rightIndex))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v9_decomposition))) _v92_term _v10_output))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) _v20_coefficient)) (fun (_v93_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_rank (fun (_v94_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v94_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex)) ((PSigma.fst (PSigma.snd
    _v9_decomposition)) _v94_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v94_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) _v20_coefficient)))) _v93_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v7_rank (fun (_v95_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.fst _v9_decomposition) _v95_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_rows _v5_inner)) _v87_leftIndex)) ((PSigma.fst (PSigma.snd _v9_decomposition)) _v95_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v91_rightIndex))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v9_decomposition))) _v95_term _v10_output))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) _v20_coefficient)) (fun (_v96_other : _v1_F) => (@Eq _v1_F _v96_other
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v7_rank (fun (_v97_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.fst _v9_decomposition) _v97_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_rows _v5_inner)) _v87_leftIndex)) ((PSigma.fst (PSigma.snd _v9_decomposition)) _v97_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v91_rightIndex))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v9_decomposition))) _v97_term _v10_output))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) _v20_coefficient)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v7_rank (fun (_v98_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v98_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex)) ((PSigma.fst
    (PSigma.snd _v9_decomposition)) _v98_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v98_term _v10_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) _v20_coefficient)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_F _v2_ring
    _v7_rank (fun (_v99_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.fst _v9_decomposition) _v99_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_rows _v5_inner)) _v87_leftIndex)) ((PSigma.fst (PSigma.snd _v9_decomposition)) _v99_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v91_rightIndex))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v9_decomposition))) _v99_term _v10_output)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) _v20_coefficient))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v91_rightIndex)
    _v10_output) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) _v20_coefficient)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v7_rank (fun (_v100_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.fst _v9_decomposition) _v100_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_rows _v5_inner)) _v87_leftIndex)) ((PSigma.fst (PSigma.snd _v9_decomposition)) _v100_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v91_rightIndex))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v9_decomposition))) _v100_term _v10_output)))) (fun (_v101_replacement : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v7_rank (fun (_v102_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.fst _v9_decomposition) _v102_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_rows _v5_inner)) _v87_leftIndex)) ((PSigma.fst (PSigma.snd _v9_decomposition)) _v102_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v91_rightIndex))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v9_decomposition))) _v102_term _v10_output))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) _v20_coefficient)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v101_replacement (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v81_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex))
    (_v16_rightValues _v81_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v91_rightIndex))) _v20_coefficient)))) rfl
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v91_rightIndex)
    _v10_output) (@Eq.ndrec _v1_F ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F
    _v2_ring _v4_rows _v6_columns _v5_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows
    _v5_inner)) _v87_leftIndex) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns))
    _v91_rightIndex) _v10_output) (fun (_v103_other : _v1_F) => (@Eq _v1_F _v103_other
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v91_rightIndex)
    _v10_output))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v7_rank (fun (_v104_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.fst _v9_decomposition) _v104_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex)) ((PSigma.fst
    (PSigma.snd _v9_decomposition)) _v104_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v5_inner _v6_columns)) _v91_rightIndex))) ((PSigma.fst (PSigma.snd (PSigma.snd _v9_decomposition))) _v104_term
    _v10_output)))) ((PSigma.snd (PSigma.snd (PSigma.snd _v9_decomposition))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v87_leftIndex) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v91_rightIndex) _v10_output)))))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v105_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_inner (fun (_v106_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v105_depthIndex
    (PSigma.mk (PSigma.fst _v10_output) _v106_innerIndex)) (_v16_rightValues _v105_depthIndex (PSigma.mk _v106_innerIndex
    (PSigma.snd _v10_output)))) _v20_coefficient))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    _v8_depth (fun (_v107_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows
    _v5_inner) (fun (_v108_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rows _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_inner _v6_columns) (fun (_v109_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_inner _v6_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v4_rows _v6_columns
    _v5_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v108_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner _v6_columns)) _v109_rightIndex)
    _v10_output) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v107_depthIndex
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v5_inner)) _v108_leftIndex))
    (_v16_rightValues _v107_depthIndex ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_inner
    _v6_columns)) _v109_rightIndex))) _v20_coefficient))))))) (fun (_v110_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_inner (fun (_v111_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v110_depthIndex
    (PSigma.mk (PSigma.fst _v10_output) _v111_innerIndex)) (_v16_rightValues _v110_depthIndex (PSigma.mk _v111_innerIndex
    (PSigma.snd _v10_output)))) _v20_coefficient)))) (fun (_v112_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockContractions.contractMatrixCoefficient _v1_F
    _v2_ring _v4_rows _v5_inner _v6_columns _v10_output (fun (_v113_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_rows _v5_inner)) => (fun (_v114_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v6_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v112_depthIndex
    _v113_leftPosition) (_v16_rightValues _v112_depthIndex _v114_rightPosition)) _v20_coefficient)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v115_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v116_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v117_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v116_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v117_innerIndex))
    (_v16_rightValues _v116_depthIndex (PSigma.mk _v117_innerIndex (PSigma.snd _v10_output))))))) _v115_depthIndex)
    _v20_coefficient))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun
    (_v118_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v119_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v120_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v119_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v120_innerIndex))
    (_v16_rightValues _v119_depthIndex (PSigma.mk _v120_innerIndex (PSigma.snd _v10_output))))))) _v118_depthIndex)
    _v20_coefficient))) (fun (_v121_other : _v1_F) => (@Eq _v1_F _v121_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v8_depth (fun (_v122_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v123_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v124_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v123_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v124_innerIndex))
    (_v16_rightValues _v123_depthIndex (PSigma.mk _v124_innerIndex (PSigma.snd _v10_output))))))) _v122_depthIndex)
    _v20_coefficient))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v125_depthIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v5_inner (fun (_v126_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v125_depthIndex
    (PSigma.mk (PSigma.fst _v10_output) _v126_innerIndex)) (_v16_rightValues _v125_depthIndex (PSigma.mk _v126_innerIndex
    (PSigma.snd _v10_output)))) _v20_coefficient))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    _v8_depth (fun (_v127_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v128_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v129_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v128_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v129_innerIndex))
    (_v16_rightValues _v128_depthIndex (PSigma.mk _v129_innerIndex (PSigma.snd _v10_output))))))) _v127_depthIndex)
    _v20_coefficient)) (fun (_v130_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_inner (fun (_v131_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v130_depthIndex
    (PSigma.mk (PSigma.fst _v10_output) _v131_innerIndex)) (_v16_rightValues _v130_depthIndex (PSigma.mk _v131_innerIndex
    (PSigma.snd _v10_output)))) _v20_coefficient)))) (fun (_v132_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v8_depth)) => (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring _v3_variables
    _v5_inner (fun (_v133_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v3_variables (_v13_leftValues _v132_depthIndex
    (PSigma.mk (PSigma.fst _v10_output) _v133_innerIndex)) (_v16_rightValues _v132_depthIndex (PSigma.mk _v133_innerIndex
    (PSigma.snd _v10_output))))) _v20_coefficient))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v8_depth
    (fun (_v134_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v135_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v134_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v135_innerIndex))
    (_v16_rightValues _v134_depthIndex (PSigma.mk _v135_innerIndex (PSigma.snd _v10_output)))))))) _v20_coefficient) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v8_depth (fun (_v136_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v137_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v136_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v137_innerIndex))
    (_v16_rightValues _v136_depthIndex (PSigma.mk _v137_innerIndex (PSigma.snd _v10_output)))))))) _v20_coefficient) (fun
    (_v138_other : _v1_F) => (@Eq _v1_F _v138_other (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v8_depth
    (fun (_v139_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v140_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v139_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v140_innerIndex))
    (_v16_rightValues _v139_depthIndex (PSigma.mk _v140_innerIndex (PSigma.snd _v10_output)))))))) _v20_coefficient))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_depth (fun (_v141_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v142_depthIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v143_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v142_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v143_innerIndex))
    (_v16_rightValues _v142_depthIndex (PSigma.mk _v143_innerIndex (PSigma.snd _v10_output))))))) _v141_depthIndex)
    _v20_coefficient))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring _v3_variables
    _v8_depth (fun (_v144_depthIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_depth)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_inner (fun (_v145_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring _v3_variables (_v13_leftValues _v144_depthIndex (PSigma.mk (PSigma.fst _v10_output) _v145_innerIndex))
    (_v16_rightValues _v144_depthIndex (PSigma.mk _v145_innerIndex (PSigma.snd _v10_output))))))) _v20_coefficient))))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity

end
