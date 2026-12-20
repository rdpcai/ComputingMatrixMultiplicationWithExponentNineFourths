import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation

def finiteCoordinateDecision (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) (_v3_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_length)) : (xmlCoproduct% ((_v2_left = _v3_right)) ((((_v2_left = _v3_right) → False) : Prop))) :=
  (xmlSumElim% ((fun (_v4_sameDegree : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v2_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v3_right))) => (xmlSumInl% ((_v2_left = _v3_right))
    ((((_v2_left = _v3_right) → False) : Prop)) ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_length
    _v2_left _v3_right _v4_sameDegree))))) ((fun (_v5_differentDegree : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_length _v2_left) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v3_right)) → False) : Prop)) =>
    (xmlSumInr% ((_v2_left = _v3_right)) ((((_v2_left = _v3_right) → False) : Prop)) ((fun (_v6_sameIndex : (_v2_left =
    _v3_right)) => (_v5_differentDegree (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length) _v2_left (fun
    (_v7_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v2_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v7_value))) rfl _v3_right _v6_sameIndex)))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_length _v2_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v3_right))))

def lagrangeEvaluation (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_length)) (_v5_inverses : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length) _v3_length)) (_v6_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v7_parameter : _v1_F) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v8_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v9_congruent : (_v8_coordinate =
    _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v10_different :
    (((_v8_coordinate = _v6_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_parameter
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v8_coordinate))) (_v5_inverses _v6_selected
    _v8_coordinate)))) ((finiteCoordinateDecision _v3_length _v8_coordinate _v6_selected)))))

theorem productExtractCoordinate (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v5_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length _v5_values) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values _v4_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v6_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v7_congruent : (_v6_coordinate =
    _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v8_different :
    (((_v6_coordinate = _v4_selected) → False) : Prop)) => (_v5_values _v6_coordinate))) ((finiteCoordinateDecision _v3_length
    _v6_coordinate _v4_selected))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v9_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v10_congruent : (_v9_coordinate =
    _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v11_different : (((_v9_coordinate = _v4_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((finiteCoordinateDecision _v3_length _v9_coordinate
    _v4_selected))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v12_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v13_congruent : (_v12_coordinate =
    _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v14_different :
    (((_v12_coordinate = _v4_selected) → False) : Prop)) => (_v5_values _v12_coordinate))) ((finiteCoordinateDecision _v3_length
    _v12_coordinate _v4_selected)))))) (fun (_v15_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length _v5_values) _v15_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v16_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v17_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun
    (_v18_congruent : (_v17_coordinate = _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v19_different : (((_v17_coordinate
    = _v4_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    ((finiteCoordinateDecision _v3_length _v17_coordinate _v4_selected)))) _v16_coordinate) ((fun (_v20_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v21_congruent : (_v20_coordinate =
    _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v22_different :
    (((_v20_coordinate = _v4_selected) → False) : Prop)) => (_v5_values _v20_coordinate))) ((finiteCoordinateDecision _v3_length
    _v20_coordinate _v4_selected)))) _v16_coordinate)))) (fun (_v23_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length _v5_values) _v23_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length _v5_values) (fun (_v24_endpoint : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length _v5_values) _v24_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v25_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v26_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun
    (_v27_congruent : (_v26_coordinate = _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v28_different : (((_v26_coordinate
    = _v4_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    ((finiteCoordinateDecision _v3_length _v26_coordinate _v4_selected)))) _v25_coordinate) ((fun (_v29_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v30_congruent : (_v29_coordinate =
    _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v31_different :
    (((_v29_coordinate = _v4_selected) → False) : Prop)) => (_v5_values _v29_coordinate))) ((finiteCoordinateDecision _v3_length
    _v29_coordinate _v4_selected)))) _v25_coordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_F
    _v2_ring _v3_length _v5_values (fun (_v32_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v33_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v34_congruent : (_v33_coordinate =
    _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v35_different : (((_v33_coordinate = _v4_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((finiteCoordinateDecision _v3_length _v33_coordinate
    _v4_selected)))) _v32_coordinate) ((fun (_v36_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (xmlSumElim% ((fun (_v37_congruent : (_v36_coordinate = _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring))) ((fun (_v38_different : (((_v36_coordinate = _v4_selected) → False) : Prop)) => (_v5_values
    _v36_coordinate))) ((finiteCoordinateDecision _v3_length _v36_coordinate _v4_selected)))) _v32_coordinate))) (fun
    (_v39_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumRec% ((fun (_v47_alternative :
    (xmlCoproduct% ((_v39_coordinate = _v4_selected)) ((((_v39_coordinate = _v4_selected) → False) : Prop)))) => ((_v5_values
    _v39_coordinate) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (xmlSumElim% ((fun (_v48_same :
    (_v39_coordinate = _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v49_other : (((_v39_coordinate = _v4_selected) →
    False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (_v47_alternative)) (xmlSumElim%
    ((fun (_v50_same : (_v39_coordinate = _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    ((fun (_v51_other : (((_v39_coordinate = _v4_selected) → False) : Prop)) => (_v5_values _v39_coordinate)))
    (_v47_alternative)))))) ((finiteCoordinateDecision _v3_length _v39_coordinate _v4_selected)) ((fun (_v40_inside :
    (_v39_coordinate = _v4_selected)) => (@Eq.ndrec _v1_F (_v5_values _v4_selected) (fun (_v41_endpoint : _v1_F) => (@Eq _v1_F
    (_v5_values _v39_coordinate) _v41_endpoint)) (@Eq.ndrec _v1_F (_v5_values _v39_coordinate) (fun (_v42_endpoint : _v1_F) =>
    (@Eq _v1_F (_v5_values _v39_coordinate) _v42_endpoint)) rfl (_v5_values _v4_selected) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length) _v39_coordinate (fun (_v43_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (@Eq _v1_F (_v5_values _v39_coordinate) (_v5_values
    _v43_value))) rfl _v4_selected _v40_inside)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values
    _v4_selected) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values _v4_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v44_endpoint : _v1_F) => (@Eq _v1_F _v44_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values _v4_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) rfl (_v5_values _v4_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v2_ring (_v5_values _v4_selected)))))) ((fun (_v45_outside :
    (((_v39_coordinate = _v4_selected) → False) : Prop)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (_v5_values _v39_coordinate)) (fun
    (_v46_endpoint : _v1_F) => (@Eq _v1_F _v46_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (_v5_values _v39_coordinate)))) rfl (_v5_values
    _v39_coordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring (_v5_values _v39_coordinate)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v52_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (xmlSumElim% ((fun (_v53_congruent : (_v52_coordinate = _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v54_different :
    (((_v52_coordinate = _v4_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    ((finiteCoordinateDecision _v3_length _v52_coordinate _v4_selected))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v55_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (xmlSumElim% ((fun (_v56_congruent : (_v55_coordinate = _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring))) ((fun (_v57_different : (((_v55_coordinate = _v4_selected) → False) : Prop)) => (_v5_values
    _v55_coordinate))) ((finiteCoordinateDecision _v3_length _v55_coordinate _v4_selected))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_mul _v1_F _v2_ring _v3_length (fun (_v58_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v59_congruent : (_v58_coordinate =
    _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v60_different : (((_v58_coordinate = _v4_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((finiteCoordinateDecision _v3_length _v58_coordinate
    _v4_selected)))) (fun (_v61_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun
    (_v62_congruent : (_v61_coordinate = _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    ((fun (_v63_different : (((_v61_coordinate = _v4_selected) → False) : Prop)) => (_v5_values _v61_coordinate)))
    ((finiteCoordinateDecision _v3_length _v61_coordinate _v4_selected)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_values _v4_selected) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun
    (_v64_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v65_congruent :
    (_v64_coordinate = _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun
    (_v66_different : (((_v64_coordinate = _v4_selected) → False) : Prop)) => (_v5_values _v64_coordinate)))
    ((finiteCoordinateDecision _v3_length _v64_coordinate _v4_selected)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v67_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v68_congruent : (_v67_coordinate =
    _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v69_different : (((_v67_coordinate = _v4_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((finiteCoordinateDecision _v3_length _v67_coordinate
    _v4_selected))))) (fun (_v70_value : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v71_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v72_congruent : (_v71_coordinate =
    _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v73_different : (((_v71_coordinate = _v4_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((finiteCoordinateDecision _v3_length _v71_coordinate
    _v4_selected))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v74_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v75_congruent : (_v74_coordinate =
    _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v76_different :
    (((_v74_coordinate = _v4_selected) → False) : Prop)) => (_v5_values _v74_coordinate))) ((finiteCoordinateDecision _v3_length
    _v74_coordinate _v4_selected)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v70_value
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v77_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v78_congruent : (_v77_coordinate =
    _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v79_different :
    (((_v77_coordinate = _v4_selected) → False) : Prop)) => (_v5_values _v77_coordinate))) ((finiteCoordinateDecision _v3_length
    _v77_coordinate _v4_selected)))))))) rfl (_v5_values _v4_selected) (@Eq.ndrec _v1_F ((fun (_v80_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v81_congruent : (_v80_coordinate =
    _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v82_different : (((_v80_coordinate = _v4_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((finiteCoordinateDecision _v3_length _v80_coordinate
    _v4_selected)))) _v4_selected) (fun (_v83_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v84_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v85_congruent : (_v84_coordinate =
    _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v86_different : (((_v84_coordinate = _v4_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((finiteCoordinateDecision _v3_length _v84_coordinate
    _v4_selected))))) _v83_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring
    _v3_length (fun (_v87_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun
    (_v88_congruent : (_v87_coordinate = _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v89_different : (((_v87_coordinate
    = _v4_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    ((finiteCoordinateDecision _v3_length _v87_coordinate _v4_selected))))) (fun (_v90_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v91_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v92_congruent : (_v91_coordinate =
    _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v93_different : (((_v91_coordinate = _v4_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((finiteCoordinateDecision _v3_length _v91_coordinate
    _v4_selected))))) _v90_endpoint)) rfl ((fun (_v94_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length))
    => (xmlSumElim% ((fun (_v95_congruent : (_v94_coordinate = _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v96_different
    : (((_v94_coordinate = _v4_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) ((finiteCoordinateDecision _v3_length _v94_coordinate _v4_selected)))) _v4_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_single _v1_F _v2_ring _v3_length _v4_selected (fun (_v97_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v98_congruent : (_v97_coordinate =
    _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v99_different : (((_v97_coordinate = _v4_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((finiteCoordinateDecision _v3_length _v97_coordinate
    _v4_selected)))) (fun (_v100_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun
    (_v101_different : (((_v100_coordinate = _v4_selected) → False) : Prop)) => (xmlSumRec% ((fun (_v104_alternative :
    (xmlCoproduct% ((_v100_coordinate = _v4_selected)) ((((_v100_coordinate = _v4_selected) → False) : Prop)))) => ((xmlSumElim%
    ((fun (_v105_same : (_v100_coordinate = _v4_selected)) => (_v5_values _v4_selected))) ((fun (_v106_other : (((_v100_coordinate
    = _v4_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    (_v104_alternative)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) ((finiteCoordinateDecision
    _v3_length _v100_coordinate _v4_selected)) ((fun (_v102_inside : (_v100_coordinate = _v4_selected)) => (@False.elim
    ((_v5_values _v4_selected) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (_v101_different
    _v102_inside)))) ((fun (_v103_outside : (((_v100_coordinate = _v4_selected) → False) : Prop)) => rfl))))))) (_v5_values
    _v4_selected) (xmlSumRec% ((fun (_v109_alternative : (xmlCoproduct% ((_v4_selected = _v4_selected)) ((((_v4_selected =
    _v4_selected) → False) : Prop)))) => ((xmlSumElim% ((fun (_v110_same : (_v4_selected = _v4_selected)) => (_v5_values
    _v4_selected))) ((fun (_v111_other : (((_v4_selected = _v4_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (_v109_alternative)) = (_v5_values _v4_selected))))
    ((finiteCoordinateDecision _v3_length _v4_selected _v4_selected)) ((fun (_v107_inside : (_v4_selected = _v4_selected)) =>
    rfl)) ((fun (_v108_outside : (((_v4_selected = _v4_selected) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) = (_v5_values _v4_selected)) (_v108_outside rfl))))))))

def productOutsideCoordinate (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v5_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v6_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v7_congruent : (_v6_coordinate =
    _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v8_different :
    (((_v6_coordinate = _v4_selected) → False) : Prop)) => (_v5_values _v6_coordinate))) ((finiteCoordinateDecision _v3_length
    _v6_coordinate _v4_selected)))))

theorem lagrangeEvaluation_atOther (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v5_inverses :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)
    _v3_length)) (_v6_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v7_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v8_different : (((_v7_sample = _v6_selected) → False) :
    Prop)) : ((lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes _v5_inverses _v6_selected (_v4_nodes _v7_sample)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (productOutsideCoordinate _v1_F _v2_ring _v3_length
    _v7_sample (fun (_v9_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun
    (_v10_congruent : (_v9_coordinate = _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    ((fun (_v11_different : (((_v9_coordinate = _v6_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v4_nodes _v7_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v9_coordinate))) (_v5_inverses _v6_selected _v9_coordinate)))) ((finiteCoordinateDecision _v3_length _v9_coordinate
    _v6_selected)))))) (fun (_v12_endpoint : _v1_F) => (@Eq _v1_F (lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes
    _v5_inverses _v6_selected (_v4_nodes _v7_sample)) _v12_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v13_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v14_congruent : (_v13_coordinate =
    _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v15_different :
    (((_v13_coordinate = _v6_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v7_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v13_coordinate))) (_v5_inverses _v6_selected
    _v13_coordinate)))) ((finiteCoordinateDecision _v3_length _v13_coordinate _v6_selected)))) _v7_sample)
    (productOutsideCoordinate _v1_F _v2_ring _v3_length _v7_sample (fun (_v16_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v17_congruent : (_v16_coordinate =
    _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v18_different :
    (((_v16_coordinate = _v6_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v7_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v16_coordinate))) (_v5_inverses _v6_selected
    _v16_coordinate)))) ((finiteCoordinateDecision _v3_length _v16_coordinate _v6_selected)))))) (fun (_v19_endpoint : _v1_F) =>
    (@Eq _v1_F (lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes _v5_inverses _v6_selected (_v4_nodes _v7_sample))
    _v19_endpoint)) (@Eq.ndrec _v1_F (lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes _v5_inverses _v6_selected (_v4_nodes
    _v7_sample)) (fun (_v20_endpoint : _v1_F) => (@Eq _v1_F (lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes _v5_inverses
    _v6_selected (_v4_nodes _v7_sample)) _v20_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((fun (_v21_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v22_congruent
    : (_v21_coordinate = _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun
    (_v23_different : (((_v21_coordinate = _v6_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v7_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v21_coordinate))) (_v5_inverses _v6_selected
    _v21_coordinate)))) ((finiteCoordinateDecision _v3_length _v21_coordinate _v6_selected)))) _v7_sample)
    (productOutsideCoordinate _v1_F _v2_ring _v3_length _v7_sample (fun (_v24_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v25_congruent : (_v24_coordinate =
    _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v26_different :
    (((_v24_coordinate = _v6_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v7_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v24_coordinate))) (_v5_inverses _v6_selected
    _v24_coordinate)))) ((finiteCoordinateDecision _v3_length _v24_coordinate _v6_selected)))))) (productExtractCoordinate _v1_F
    _v2_ring _v3_length _v7_sample (fun (_v27_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (xmlSumElim% ((fun (_v28_congruent : (_v27_coordinate = _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring))) ((fun (_v29_different : (((_v27_coordinate = _v6_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v4_nodes _v7_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v27_coordinate))) (_v5_inverses _v6_selected _v27_coordinate)))) ((finiteCoordinateDecision _v3_length _v27_coordinate
    _v6_selected)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (productOutsideCoordinate _v1_F _v2_ring _v3_length
    _v7_sample (fun (_v30_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun
    (_v31_congruent : (_v30_coordinate = _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    ((fun (_v32_different : (((_v30_coordinate = _v6_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v4_nodes _v7_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v30_coordinate))) (_v5_inverses _v6_selected _v30_coordinate)))) ((finiteCoordinateDecision _v3_length _v30_coordinate
    _v6_selected)))))) (@Eq.ndrec _v1_F ((fun (_v33_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (xmlSumElim% ((fun (_v34_congruent : (_v33_coordinate = _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring))) ((fun (_v35_different : (((_v33_coordinate = _v6_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v4_nodes _v7_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v33_coordinate))) (_v5_inverses _v6_selected _v33_coordinate)))) ((finiteCoordinateDecision _v3_length _v33_coordinate
    _v6_selected)))) _v7_sample) (fun (_v36_value : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((fun (_v37_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun
    (_v38_congruent : (_v37_coordinate = _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    ((fun (_v39_different : (((_v37_coordinate = _v6_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v4_nodes _v7_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v37_coordinate))) (_v5_inverses _v6_selected _v37_coordinate)))) ((finiteCoordinateDecision _v3_length _v37_coordinate
    _v6_selected)))) _v7_sample) (productOutsideCoordinate _v1_F _v2_ring _v3_length _v7_sample (fun (_v40_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v41_congruent : (_v40_coordinate =
    _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v42_different :
    (((_v40_coordinate = _v6_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v7_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v40_coordinate))) (_v5_inverses _v6_selected
    _v40_coordinate)))) ((finiteCoordinateDecision _v3_length _v40_coordinate _v6_selected))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v36_value (productOutsideCoordinate _v1_F _v2_ring
    _v3_length _v7_sample (fun (_v43_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim%
    ((fun (_v44_congruent : (_v43_coordinate = _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) ((fun (_v45_different : (((_v43_coordinate = _v6_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v4_nodes _v7_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v43_coordinate))) (_v5_inverses _v6_selected _v43_coordinate)))) ((finiteCoordinateDecision _v3_length _v43_coordinate
    _v6_selected)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (xmlSumRec% ((fun
    (_v51_alternative : (xmlCoproduct% ((_v7_sample = _v6_selected)) ((((_v7_sample = _v6_selected) → False) : Prop)))) =>
    ((xmlSumElim% ((fun (_v52_same : (_v7_sample = _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) ((fun (_v53_other : (((_v7_sample = _v6_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v4_nodes _v7_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v7_sample)))
    (_v5_inverses _v6_selected _v7_sample)))) (_v51_alternative)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))) ((finiteCoordinateDecision _v3_length _v7_sample _v6_selected)) ((fun (_v46_inside : (_v7_sample = _v6_selected))
    => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v8_different _v46_inside)))) ((fun (_v47_outside :
    (((_v7_sample = _v6_selected) → False) : Prop)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v5_inverses _v6_selected _v7_sample)) (fun
    (_v48_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v7_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v7_sample))) (_v5_inverses _v6_selected
    _v7_sample)) _v48_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v7_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v7_sample))) (_v5_inverses _v6_selected
    _v7_sample)) (fun (_v49_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v7_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v7_sample))) (_v5_inverses _v6_selected
    _v7_sample)) _v49_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v5_inverses _v6_selected _v7_sample)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v7_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v7_sample))) (fun (_v50_value : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v4_nodes _v7_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v7_sample))) (_v5_inverses _v6_selected _v7_sample)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v50_value (_v5_inverses _v6_selected _v7_sample)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_neg _v1_F _v2_ring (_v4_nodes _v7_sample))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (_v5_inverses _v6_selected _v7_sample))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (productOutsideCoordinate _v1_F _v2_ring _v3_length
    _v7_sample (fun (_v54_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun
    (_v55_congruent : (_v54_coordinate = _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    ((fun (_v56_different : (((_v54_coordinate = _v6_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v4_nodes _v7_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v54_coordinate))) (_v5_inverses _v6_selected _v54_coordinate)))) ((finiteCoordinateDecision _v3_length _v54_coordinate
    _v6_selected)))))))

theorem lagrangeEvaluation_atSelected (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v5_inverses :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)
    _v3_length)) (_v6_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v8_inverseLaws : ((∀
    (_v7_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), (((((_v7_coordinate = _v6_selected) → False)
    : Prop) → ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v6_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v7_coordinate))) (_v5_inverses _v6_selected
    _v7_coordinate)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) : Prop)) : Prop)) :
    ((lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes _v5_inverses _v6_selected (_v4_nodes _v6_selected)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v9_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F (lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes _v5_inverses
    _v6_selected (_v4_nodes _v6_selected)) _v10_endpoint)) (@Eq.ndrec _v1_F (lagrangeEvaluation _v1_F _v2_ring _v3_length
    _v4_nodes _v5_inverses _v6_selected (_v4_nodes _v6_selected)) (fun (_v11_endpoint : _v1_F) => (@Eq _v1_F (lagrangeEvaluation
    _v1_F _v2_ring _v3_length _v4_nodes _v5_inverses _v6_selected (_v4_nodes _v6_selected)) _v11_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v12_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_F _v2_ring _v3_length (fun (_v13_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v14_congruent : (_v13_coordinate =
    _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v15_different :
    (((_v13_coordinate = _v6_selected) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v6_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v13_coordinate))) (_v5_inverses _v6_selected
    _v13_coordinate)))) ((finiteCoordinateDecision _v3_length _v13_coordinate _v6_selected)))) (fun (_v16_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)) (fun (_v17_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumRec% ((fun
    (_v20_alternative : (xmlCoproduct% ((_v17_coordinate = _v6_selected)) ((((_v17_coordinate = _v6_selected) → False) : Prop))))
    => ((xmlSumElim% ((fun (_v21_same : (_v17_coordinate = _v6_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring))) ((fun (_v22_other : (((_v17_coordinate = _v6_selected) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v4_nodes _v6_selected) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v17_coordinate))) (_v5_inverses _v6_selected _v17_coordinate)))) (_v20_alternative)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) ((finiteCoordinateDecision _v3_length _v17_coordinate
    _v6_selected)) ((fun (_v18_inside : (_v17_coordinate = _v6_selected)) => rfl)) ((fun (_v19_outside : (((_v17_coordinate =
    _v6_selected) → False) : Prop)) => (_v8_inverseLaws _v17_coordinate _v19_outside)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_const_one _v1_F _v2_ring _v3_length))

end rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation

end
