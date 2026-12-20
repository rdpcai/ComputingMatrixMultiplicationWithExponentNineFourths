import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockFoldPolynomials

theorem foldMatrixPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_outputs : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_constantValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constants)) (_v8_originalPolynomials :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputs) _v5_hostCount)) (_v9_terms : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_initial :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)) (_v13_step : (∀ (_v11_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_terms)), (∀ (_v12_state :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)), (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs
    _v5_hostCount _v6_outputs)))) (_v15_weights : (∀ (_v14_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_terms)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputs) _v6_outputs))) (_v17_initialProof : (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst _v10_initial) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial
    _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst _v10_initial) _v7_constantValues (PSigma.fst (PSigma.snd _v10_initial)))
    (PSigma.fst (PSigma.snd (PSigma.snd _v10_initial)))) ((∀ (_v16_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_outputs)), (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v10_initial) _v7_constantValues (PSigma.fst (PSigma.snd _v10_initial))) ((PSigma.snd (PSigma.snd (PSigma.snd _v10_initial)))
    _v16_output)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) : Prop))) (_v22_stepProof : ((∀ (_v18_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_terms)), ((∀ (_v19_state :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)), ((∀ (_v20_frame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst _v19_state) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs (PSigma.fst _v19_state) _v7_constantValues (PSigma.fst (PSigma.snd _v19_state))) (PSigma.fst
    (PSigma.snd (PSigma.snd _v19_state))))), (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst (_v13_step _v18_term _v19_state))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v13_step _v18_term _v19_state)) _v7_constantValues (PSigma.fst (PSigma.snd (_v13_step _v18_term _v19_state)))) (PSigma.fst
    (PSigma.snd (PSigma.snd (_v13_step _v18_term _v19_state))))) ((∀ (_v21_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v13_step _v18_term _v19_state)) _v7_constantValues (PSigma.fst (PSigma.snd (_v13_step _v18_term _v19_state)))) ((PSigma.snd
    (PSigma.snd (PSigma.snd (_v13_step _v18_term _v19_state)))) _v21_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs (_v15_weights _v18_term _v21_output)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v19_state) _v7_constantValues (PSigma.fst (PSigma.snd _v19_state))) ((PSigma.snd (PSigma.snd (PSigma.snd _v19_state)))
    _v21_output))))) : Prop))) : Prop)) : Prop)) : Prop)) : (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v9_terms _v13_step _v10_initial)) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v9_terms _v13_step _v10_initial)) _v7_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v9_terms _v13_step _v10_initial)))) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v9_terms _v13_step _v10_initial))))) ((∀ (_v23_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_outputs)), (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v9_terms _v13_step _v10_initial)) _v7_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v9_terms _v13_step _v10_initial)))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v9_terms _v13_step _v10_initial)))) _v23_output)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum
    _v1_F _v2_ring _v4_inputs _v9_terms (fun (_v24_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_terms)) =>
    (_v15_weights _v24_term _v23_output))))) : Prop)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v25_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v28_currentStep : (∀ (_v26_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_bound)), (∀ (_v27_state :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)), (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs
    _v5_hostCount _v6_outputs)))), ((∀ (_v30_currentWeights : (∀ (_v29_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v25_bound)), (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v6_outputs))), ((∀ (_v35_currentProof : ((∀
    (_v31_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_bound)), ((∀ (_v32_state :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)), ((∀ (_v33_frame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst _v32_state) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs (PSigma.fst _v32_state) _v7_constantValues (PSigma.fst (PSigma.snd _v32_state))) (PSigma.fst
    (PSigma.snd (PSigma.snd _v32_state))))), (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst (_v28_currentStep _v31_term _v32_state))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v28_currentStep _v31_term _v32_state)) _v7_constantValues (PSigma.fst (PSigma.snd (_v28_currentStep _v31_term _v32_state))))
    (PSigma.fst (PSigma.snd (PSigma.snd (_v28_currentStep _v31_term _v32_state))))) ((∀ (_v34_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v28_currentStep _v31_term _v32_state)) _v7_constantValues (PSigma.fst (PSigma.snd (_v28_currentStep _v31_term _v32_state))))
    ((PSigma.snd (PSigma.snd (PSigma.snd (_v28_currentStep _v31_term _v32_state)))) _v34_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs (_v30_currentWeights _v31_term _v34_output)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_state) _v7_constantValues (PSigma.fst (PSigma.snd _v32_state))) ((PSigma.snd (PSigma.snd (PSigma.snd _v32_state)))
    _v34_output))))) : Prop))) : Prop)) : Prop)) : Prop)), (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v25_bound _v28_currentStep _v10_initial))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v25_bound _v28_currentStep _v10_initial)) _v7_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v25_bound _v28_currentStep _v10_initial)))) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v25_bound _v28_currentStep _v10_initial))))) ((∀ (_v36_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v25_bound _v28_currentStep _v10_initial)) _v7_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v25_bound _v28_currentStep _v10_initial)))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v25_bound _v28_currentStep _v10_initial)))) _v36_output))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v4_inputs _v25_bound (fun (_v37_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_bound)) => (_v30_currentWeights _v37_term _v36_output))))) : Prop))) :
    Prop)) : Prop)) : Prop)) (fun (_v40_currentStep : (∀ (_v38_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (∀ (_v39_state :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)), (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs
    _v5_hostCount _v6_outputs)))) => (fun (_v42_currentWeights : (∀ (_v41_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v6_outputs))) => (fun (_v47_currentProof :
    ((∀ (_v43_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    ((∀ (_v44_state : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs
    _v5_hostCount _v6_outputs)), ((∀ (_v45_frame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst _v44_state) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs (PSigma.fst _v44_state) _v7_constantValues (PSigma.fst (PSigma.snd _v44_state))) (PSigma.fst
    (PSigma.snd (PSigma.snd _v44_state))))), (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst (_v40_currentStep _v43_term _v44_state))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v40_currentStep _v43_term _v44_state)) _v7_constantValues (PSigma.fst (PSigma.snd (_v40_currentStep _v43_term _v44_state))))
    (PSigma.fst (PSigma.snd (PSigma.snd (_v40_currentStep _v43_term _v44_state))))) ((∀ (_v46_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v40_currentStep _v43_term _v44_state)) _v7_constantValues (PSigma.fst (PSigma.snd (_v40_currentStep _v43_term _v44_state))))
    ((PSigma.snd (PSigma.snd (PSigma.snd (_v40_currentStep _v43_term _v44_state)))) _v46_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs (_v42_currentWeights _v43_term _v46_output)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v44_state) _v7_constantValues (PSigma.fst (PSigma.snd _v44_state))) ((PSigma.snd (PSigma.snd (PSigma.snd _v44_state)))
    _v46_output))))) : Prop))) : Prop)) : Prop)) : Prop)) => _v17_initialProof))) (fun (_v48_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v61_induction : ((∀ (_v51_currentStep : (∀ (_v49_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)), (∀ (_v50_state :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)), (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs
    _v5_hostCount _v6_outputs)))), ((∀ (_v53_currentWeights : (∀ (_v52_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v48_previous)), (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v6_outputs))), ((∀ (_v58_currentProof : ((∀
    (_v54_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)), ((∀ (_v55_state :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)), ((∀ (_v56_frame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst _v55_state) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs (PSigma.fst _v55_state) _v7_constantValues (PSigma.fst (PSigma.snd _v55_state))) (PSigma.fst
    (PSigma.snd (PSigma.snd _v55_state))))), (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst (_v51_currentStep _v54_term _v55_state))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v51_currentStep _v54_term _v55_state)) _v7_constantValues (PSigma.fst (PSigma.snd (_v51_currentStep _v54_term _v55_state))))
    (PSigma.fst (PSigma.snd (PSigma.snd (_v51_currentStep _v54_term _v55_state))))) ((∀ (_v57_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v51_currentStep _v54_term _v55_state)) _v7_constantValues (PSigma.fst (PSigma.snd (_v51_currentStep _v54_term _v55_state))))
    ((PSigma.snd (PSigma.snd (PSigma.snd (_v51_currentStep _v54_term _v55_state)))) _v57_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs (_v53_currentWeights _v54_term _v57_output)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v55_state) _v7_constantValues (PSigma.fst (PSigma.snd _v55_state))) ((PSigma.snd (PSigma.snd (PSigma.snd _v55_state)))
    _v57_output))))) : Prop))) : Prop)) : Prop)) : Prop)), (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v48_previous _v51_currentStep _v10_initial))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v48_previous _v51_currentStep _v10_initial)) _v7_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v48_previous _v51_currentStep _v10_initial)))) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v48_previous _v51_currentStep _v10_initial))))) ((∀ (_v59_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v48_previous _v51_currentStep _v10_initial)) _v7_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v48_previous _v51_currentStep _v10_initial)))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v48_previous _v51_currentStep _v10_initial)))) _v59_output))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v4_inputs _v48_previous (fun (_v60_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) => (_v53_currentWeights _v60_term _v59_output))))) : Prop)))
    : Prop)) : Prop)) : Prop)) => (fun (_v64_currentStep : (∀ (_v62_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v48_previous))), (∀ (_v63_state :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)), (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs
    _v5_hostCount _v6_outputs)))) => (fun (_v66_currentWeights : (∀ (_v65_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v48_previous))), (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v6_outputs))) => (fun (_v71_currentProof :
    ((∀ (_v67_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v48_previous))), ((∀ (_v68_state : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    _v3_constants _v4_inputs _v5_hostCount _v6_outputs)), ((∀ (_v69_frame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst _v68_state) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs (PSigma.fst _v68_state) _v7_constantValues (PSigma.fst (PSigma.snd _v68_state))) (PSigma.fst
    (PSigma.snd (PSigma.snd _v68_state))))), (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst (_v64_currentStep _v67_term _v68_state))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v64_currentStep _v67_term _v68_state)) _v7_constantValues (PSigma.fst (PSigma.snd (_v64_currentStep _v67_term _v68_state))))
    (PSigma.fst (PSigma.snd (PSigma.snd (_v64_currentStep _v67_term _v68_state))))) ((∀ (_v70_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v64_currentStep _v67_term _v68_state)) _v7_constantValues (PSigma.fst (PSigma.snd (_v64_currentStep _v67_term _v68_state))))
    ((PSigma.snd (PSigma.snd (PSigma.snd (_v64_currentStep _v67_term _v68_state)))) _v70_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs (_v66_currentWeights _v67_term _v70_output)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v68_state) _v7_constantValues (PSigma.fst (PSigma.snd _v68_state))) ((PSigma.snd (PSigma.snd (PSigma.snd _v68_state)))
    _v70_output))))) : Prop))) : Prop)) : Prop)) : Prop)) => ((fun (_v72_tailFrame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)) => (fun (_v76_tailProof : (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst _v72_tailFrame) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial
    _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst _v72_tailFrame) _v7_constantValues (PSigma.fst (PSigma.snd
    _v72_tailFrame))) (PSigma.fst (PSigma.snd (PSigma.snd _v72_tailFrame)))) ((∀ (_v73_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v72_tailFrame) _v7_constantValues (PSigma.fst (PSigma.snd _v72_tailFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v72_tailFrame))) _v73_output)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v4_inputs
    _v48_previous (fun (_v74_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) => ((fun (_v75_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) => (_v66_currentWeights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v48_previous _v75_tailIndex))) _v74_term _v73_output))))) : Prop)))
    => ((fun (_v78_stepEvidence : (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous)
    _v72_tailFrame)) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    _v4_inputs (PSigma.fst (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous)
    _v72_tailFrame)) _v7_constantValues (PSigma.fst (PSigma.snd (_v64_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame)))) (PSigma.fst (PSigma.snd (PSigma.snd
    (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame))))) ((∀ (_v77_output
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame)) _v7_constantValues
    (PSigma.fst (PSigma.snd (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous)
    _v72_tailFrame)))) ((PSigma.snd (PSigma.snd (PSigma.snd (_v64_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame)))) _v77_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs (_v66_currentWeights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v77_output)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v72_tailFrame) _v7_constantValues (PSigma.fst (PSigma.snd _v72_tailFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v72_tailFrame))) _v77_output))))) : Prop))) => ((fun (_v81_typedResult : (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous)
    _v72_tailFrame)) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    _v4_inputs (PSigma.fst (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous)
    _v72_tailFrame)) _v7_constantValues (PSigma.fst (PSigma.snd (_v64_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame)))) (PSigma.fst (PSigma.snd (PSigma.snd
    (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame))))) ((∀ (_v79_output
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame)) _v7_constantValues
    (PSigma.fst (PSigma.snd (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous)
    _v72_tailFrame)))) ((PSigma.snd (PSigma.snd (PSigma.snd (_v64_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame)))) _v79_output))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v48_previous) (fun (_v80_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v48_previous))) =>
    (_v66_currentWeights _v80_term _v79_output))))) : Prop))) => _v81_typedResult) (And.intro (And.left _v78_stepEvidence) (fun
    (_v82_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_outputs)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame)) _v7_constantValues
    (PSigma.fst (PSigma.snd (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous)
    _v72_tailFrame)))) ((PSigma.snd (PSigma.snd (PSigma.snd (_v64_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame)))) _v82_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs (_v66_currentWeights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v82_output)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v72_tailFrame) _v7_constantValues (PSigma.fst (PSigma.snd _v72_tailFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v72_tailFrame))) _v82_output))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs
    (_v66_currentWeights (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v82_output)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v4_inputs _v48_previous (fun (_v83_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) => ((fun (_v84_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) => (_v66_currentWeights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v48_previous _v84_tailIndex))) _v83_term _v82_output)))) ((And.right
    _v78_stepEvidence) _v82_output) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_congr _v1_F _v2_ring _v4_inputs
    (_v66_currentWeights (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v82_output) (_v66_currentWeights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v82_output)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v72_tailFrame) _v7_constantValues (PSigma.fst (PSigma.snd _v72_tailFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v72_tailFrame))) _v82_output)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v4_inputs
    _v48_previous (fun (_v85_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) => ((fun (_v86_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) => (_v66_currentWeights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v48_previous _v86_tailIndex))) _v85_term _v82_output)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v4_inputs (_v66_currentWeights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v82_output)) ((And.right _v76_tailProof)
    _v82_output))))))) (_v71_currentProof (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v48_previous) _v72_tailFrame
    (And.left _v76_tailProof))))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs) _v48_previous (fun (_v87_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) =>
    (_v64_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v48_previous _v87_tailIndex))) _v10_initial)
    (_v61_induction (fun (_v88_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) => (_v64_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v48_previous _v88_tailIndex))) (fun (_v89_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) => (_v66_currentWeights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v48_previous _v89_tailIndex))) (fun (_v90_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v48_previous)) => (fun (_v91_state :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v6_outputs)) => (fun (_v92_frame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    _v8_originalPolynomials (PSigma.fst _v91_state) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs (PSigma.fst _v91_state) _v7_constantValues (PSigma.fst (PSigma.snd _v91_state))) (PSigma.fst
    (PSigma.snd (PSigma.snd _v91_state))))) => (_v71_currentProof (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v48_previous _v90_tailIndex) _v91_state _v92_frame))))))))))) _v9_terms) _v13_step _v15_weights _v22_stepProof)

theorem swapPolynomialSums (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_secondCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_values : (∀ (_v6_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)), (∀ (_v7_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)))) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v9_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun (_v10_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (_v8_values _v9_first _v10_second)))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun (_v11_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v12_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (_v8_values _v12_first _v11_second)))))) :=
  (fun (_v13_coefficient : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v3_variables)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_secondCount (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_firstCount (fun (_v15_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_values _v15_first
    _v14_second) _v13_coefficient))))) (fun (_v16_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v17_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun (_v18_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (_v8_values _v17_first _v18_second)))))
    _v13_coefficient) _v16_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v4_firstCount (fun (_v19_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_secondCount (fun (_v20_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_values _v19_first
    _v20_second) _v13_coefficient))))) (fun (_v21_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v22_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun (_v23_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (_v8_values _v22_first _v23_second)))))
    _v13_coefficient) _v21_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v4_firstCount (fun (_v24_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v25_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun (_v26_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (_v8_values _v25_first _v26_second)))) _v24_first)
    _v13_coefficient))) (fun (_v27_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v28_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun (_v29_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (_v8_values _v28_first _v29_second)))))
    _v13_coefficient) _v27_nextValue)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring
    _v3_variables _v4_firstCount (fun (_v30_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun (_v31_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (_v8_values _v30_first _v31_second))))
    _v13_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_firstCount (fun (_v32_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v5_secondCount (fun (_v33_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_values _v32_first
    _v33_second) _v13_coefficient))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v4_firstCount
    (fun (_v34_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v35_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun (_v36_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (_v8_values _v35_first _v36_second)))) _v34_first)
    _v13_coefficient)) (fun (_v37_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_secondCount (fun (_v38_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_values _v37_first
    _v38_second) _v13_coefficient)))) (fun (_v39_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring _v3_variables _v5_secondCount (fun
    (_v40_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (_v8_values _v39_first _v40_second))
    _v13_coefficient)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_secondCount (fun (_v41_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_firstCount (fun (_v42_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_values _v42_first
    _v41_second) _v13_coefficient))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring _v4_firstCount
    _v5_secondCount (fun (_v43_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (fun (_v44_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_values _v43_first
    _v44_second) _v13_coefficient))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun
    (_v45_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v46_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (_v8_values _v46_first _v45_second)))))
    _v13_coefficient) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun
    (_v47_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v48_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (_v8_values _v48_first _v47_second)))))
    _v13_coefficient) (fun (_v49_other : _v1_F) => (@Eq _v1_F _v49_other
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun (_v50_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v51_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (_v8_values _v51_first _v50_second)))))
    _v13_coefficient))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_secondCount (fun (_v52_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_firstCount (fun (_v53_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_values _v53_first
    _v52_second) _v13_coefficient))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    _v5_secondCount (fun (_v54_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v55_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v56_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (_v8_values _v56_first _v55_second)))) _v54_second)
    _v13_coefficient))) (fun (_v57_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v5_secondCount (fun (_v58_second
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v59_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (_v8_values _v59_first _v58_second)))))
    _v13_coefficient) _v57_nextValue)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring
    _v3_variables _v5_secondCount (fun (_v60_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v61_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (_v8_values _v61_first _v60_second)))) _v13_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_secondCount (fun (_v62_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_firstCount (fun (_v63_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_values _v63_first
    _v62_second) _v13_coefficient))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v5_secondCount
    (fun (_v64_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables ((fun (_v65_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_firstCount (fun (_v66_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (_v8_values _v66_first _v65_second)))) _v64_second)
    _v13_coefficient)) (fun (_v67_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_firstCount (fun (_v68_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_F _v2_ring _v3_variables (_v8_values _v68_first
    _v67_second) _v13_coefficient)))) (fun (_v69_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum_coefficient _v1_F _v2_ring _v3_variables _v4_firstCount (fun
    (_v70_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (_v8_values _v70_first _v69_second))
    _v13_coefficient)))))))

theorem splitMatrixOutputPolynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_tailRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_tailColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)))
    (_v10_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v10_column)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v11_tailInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v4_inner (fun (_v12_baseInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v13_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v14_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst (show (PSigma
    (fun (_v15_pairComponent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_tailRows)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))) from (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row)) _v13_tailInner))) (PSigma.fst
    _v14_leftPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd (show (PSigma (fun (_v16_pairComponent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_tailRows)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))) from (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row)) _v13_tailInner))) (PSigma.snd
    _v14_leftPosition))))))) _v11_tailInnerIndex (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row)) _v12_baseInnerIndex)) ((fun
    (_v17_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v18_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst (show (PSigma
    (fun (_v19_pairComponent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_tailColumns))) from (PSigma.mk _v17_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v18_rightPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) (PSigma.mk (PSigma.snd (show (PSigma (fun (_v20_pairComponent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v8_tailColumns))) from (PSigma.mk _v17_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.snd
    _v18_rightPosition))))))) _v11_tailInnerIndex (PSigma.mk _v12_baseInnerIndex (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column)))))))))) :=
  (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v10_column)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner) (fun (_v21_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)))
    => ((fun (_v22_tailInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v23_baseInnerIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v24_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v25_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v26_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v26_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v27_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v27_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v24_tailInner))) (PSigma.fst _v25_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v28_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v28_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v29_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v29_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v24_tailInner))) (PSigma.snd _v25_leftPosition)))))))) _v22_tailInnerIndex ((fun
    (_v30_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v30_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v23_baseInnerIndex))) ((fun (_v31_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (fun (_v32_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v33_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v33_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v34_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v34_typedPosition) (PSigma.mk _v31_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v32_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v35_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v35_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v36_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v36_typedPosition) (PSigma.mk _v31_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.snd
    _v32_rightPosition)))))))) _v22_tailInnerIndex ((fun (_v37_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v37_typedPosition) (PSigma.mk
    _v23_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner)) _v21_innerIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v21_innerIndex)))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v38_tailInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v4_inner (fun (_v39_baseInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v40_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v41_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v42_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v42_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v43_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v43_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v40_tailInner))) (PSigma.fst _v41_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v44_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v44_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v45_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v45_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v40_tailInner))) (PSigma.snd _v41_leftPosition)))))))) _v38_tailInnerIndex ((fun
    (_v46_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v46_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v39_baseInnerIndex))) ((fun (_v47_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (fun (_v48_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v49_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v49_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v50_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v50_typedPosition) (PSigma.mk _v47_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v48_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v51_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v51_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v52_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v52_typedPosition) (PSigma.mk _v47_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.snd
    _v48_rightPosition)))))))) _v38_tailInnerIndex ((fun (_v53_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v53_typedPosition) (PSigma.mk
    _v39_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.polynomialSumCongr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner) (fun (_v54_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v54_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v54_innerIndex _v10_column)))) (fun
    (_v55_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner))) => ((fun (_v56_tailInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v57_baseInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v58_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v59_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v60_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v60_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v61_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v61_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v58_tailInner))) (PSigma.fst _v59_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v62_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v62_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v63_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v63_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v58_tailInner))) (PSigma.snd _v59_leftPosition)))))))) _v56_tailInnerIndex ((fun
    (_v64_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v64_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v57_baseInnerIndex))) ((fun (_v65_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (fun (_v66_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v67_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v67_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v68_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v68_typedPosition) (PSigma.mk _v65_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v66_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v69_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v69_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v70_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v70_typedPosition) (PSigma.mk _v65_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.snd
    _v66_rightPosition)))))))) _v56_tailInnerIndex ((fun (_v71_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v71_typedPosition) (PSigma.mk
    _v57_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner)) _v55_innerIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v55_innerIndex)))) (fun
    (_v72_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v73_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)))
    => ((fun (_v74_tailInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v75_baseInnerIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v76_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v77_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v78_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v78_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v79_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v79_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v76_tailInner))) (PSigma.fst _v77_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v80_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v80_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v81_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v81_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v76_tailInner))) (PSigma.snd _v77_leftPosition)))))))) _v74_tailInnerIndex ((fun
    (_v82_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v82_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v75_baseInnerIndex))) ((fun (_v83_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (fun (_v84_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v85_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v85_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v86_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v86_typedPosition) (PSigma.mk _v83_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v84_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v87_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v87_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v88_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v88_typedPosition) (PSigma.mk _v83_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.snd
    _v84_rightPosition)))))))) _v74_tailInnerIndex ((fun (_v89_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v89_typedPosition) (PSigma.mk
    _v75_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner)) _v73_innerIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v73_innerIndex)))) _v72_innerIndex)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v72_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v72_innerIndex _v10_column))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v72_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v72_innerIndex _v10_column))) (fun
    (_v90_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v90_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v72_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v72_innerIndex _v10_column)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v72_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v72_innerIndex _v10_column)))) ((fun
    (_v91_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner))) => ((fun (_v92_tailInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v93_baseInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v94_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v95_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v96_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v96_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v97_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v97_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v94_tailInner))) (PSigma.fst _v95_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v98_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v98_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v99_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v99_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v94_tailInner))) (PSigma.snd _v95_leftPosition)))))))) _v92_tailInnerIndex ((fun
    (_v100_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v100_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v93_baseInnerIndex))) ((fun (_v101_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (fun (_v102_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v103_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v103_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v104_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v104_typedPosition) (PSigma.mk _v101_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v102_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v105_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v105_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v106_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v106_typedPosition) (PSigma.mk
    _v101_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))) (PSigma.snd _v102_rightPosition)))))))) _v92_tailInnerIndex ((fun (_v107_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v107_typedPosition) (PSigma.mk
    _v93_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner)) _v91_innerIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v91_innerIndex)))) _v72_innerIndex)
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) ((fun (_v108_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)))
    => ((fun (_v109_tailInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun
    (_v110_baseInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v111_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v112_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v113_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v113_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v114_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v114_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v111_tailInner))) (PSigma.fst _v112_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v115_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v115_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v116_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v116_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v111_tailInner))) (PSigma.snd _v112_leftPosition)))))))) _v109_tailInnerIndex ((fun
    (_v117_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v117_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v110_baseInnerIndex))) ((fun (_v118_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v119_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v120_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v120_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v121_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v121_typedPosition) (PSigma.mk _v118_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v119_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v122_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v122_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v123_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v123_typedPosition) (PSigma.mk
    _v118_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))) (PSigma.snd _v119_rightPosition)))))))) _v109_tailInnerIndex ((fun (_v124_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v124_typedPosition) (PSigma.mk
    _v110_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner)) _v108_innerIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v108_innerIndex)))) _v72_innerIndex)
    (fun (_v125_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v125_other ((fun (_v126_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)))
    => ((fun (_v127_tailInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun
    (_v128_baseInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v129_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v130_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v131_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v131_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v132_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v132_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v129_tailInner))) (PSigma.fst _v130_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v133_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v133_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v134_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v134_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v129_tailInner))) (PSigma.snd _v130_leftPosition)))))))) _v127_tailInnerIndex ((fun
    (_v135_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v135_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v128_baseInnerIndex))) ((fun (_v136_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v137_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v138_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v138_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v139_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v139_typedPosition) (PSigma.mk _v136_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v137_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v140_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v140_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v141_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v141_typedPosition) (PSigma.mk
    _v136_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))) (PSigma.snd _v137_rightPosition)))))))) _v127_tailInnerIndex ((fun (_v142_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v142_typedPosition) (PSigma.mk
    _v128_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner)) _v126_innerIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v126_innerIndex))))
    _v72_innerIndex))) rfl (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v72_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v72_innerIndex _v10_column))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v72_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v72_innerIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) ((fun (_v143_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns)) => _v143_typedPosition) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))
    _v10_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))) (fun (_v144_nextValue : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v145_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v145_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun
    (_v146_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v146_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner)) _v72_innerIndex))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v147_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v147_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v72_innerIndex))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex))))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v148_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v148_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns)) _v10_column)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))))))
    _v144_nextValue)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v149_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v149_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v72_innerIndex))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v150_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v150_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v72_innerIndex))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex))))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v151_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v151_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns)) _v10_column)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column)))))))) (fun
    (_v152_nextValue : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v153_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v153_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun
    (_v154_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v154_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner)) _v72_innerIndex))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v155_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v155_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v72_innerIndex))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex))))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v156_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v156_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns)) _v10_column)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))))))
    _v152_nextValue)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v157_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v157_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row))))) (fun
    (_v158_replacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows))) => (@Eq (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v159_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v159_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v9_row))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun
    (_v160_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v160_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner)) _v72_innerIndex))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v161_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v161_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v72_innerIndex))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex))))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v162_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v162_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns)) _v10_column)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v158_replacement ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v163_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v163_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v72_innerIndex))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v164_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v164_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v72_innerIndex))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex))))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v165_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v165_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns)) _v10_column)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column)))))))))) rfl _v9_row
    ((And.left (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))))
    _v9_row)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v72_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v72_innerIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) ((fun (_v166_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns)) => _v166_typedPosition) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))
    _v10_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v167_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v167_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v72_innerIndex))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex))))) (fun (_v168_replacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v169_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v169_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v72_innerIndex))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v170_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v170_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v72_innerIndex))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))
    _v72_innerIndex))))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v171_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v171_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns)) _v10_column)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v168_replacement))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v168_replacement ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) ((fun (_v172_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns)) => _v172_typedPosition) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))
    _v10_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))))) rfl _v72_innerIndex ((And.left (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)))) _v72_innerIndex)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v72_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v72_innerIndex _v10_column))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns
    _v5_columns)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v173_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v173_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns)) _v10_column)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (fun
    (_v174_replacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => (@Eq (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v72_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v72_innerIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) ((fun (_v175_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns)) => _v175_typedPosition) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))
    _v10_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v9_row _v72_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v72_innerIndex _v174_replacement))))) rfl
    _v10_column ((And.left (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)))) _v10_column)))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner) (fun (_v176_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)))
    => ((fun (_v177_tailInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun
    (_v178_baseInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v179_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v180_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v181_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v181_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v182_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v182_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v179_tailInner))) (PSigma.fst _v180_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v183_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v183_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v184_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v184_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v179_tailInner))) (PSigma.snd _v180_leftPosition)))))))) _v177_tailInnerIndex ((fun
    (_v185_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v185_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v178_baseInnerIndex))) ((fun (_v186_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v187_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v188_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v188_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v189_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v189_typedPosition) (PSigma.mk _v186_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v187_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v190_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v190_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v191_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v191_typedPosition) (PSigma.mk
    _v186_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))) (PSigma.snd _v187_rightPosition)))))))) _v177_tailInnerIndex ((fun (_v192_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v192_typedPosition) (PSigma.mk
    _v178_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner)) _v176_innerIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner)) _v176_innerIndex)))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v4_inner (fun (_v193_baseInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v194_tailInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v195_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v196_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v197_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v197_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v198_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v198_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v195_tailInner))) (PSigma.fst _v196_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v199_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v199_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v200_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v200_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v195_tailInner))) (PSigma.snd _v196_leftPosition)))))))) _v194_tailInnerIndex ((fun
    (_v201_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v201_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v193_baseInnerIndex))) ((fun (_v202_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v203_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v204_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v204_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v205_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v205_typedPosition) (PSigma.mk _v202_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v203_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v206_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v206_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v207_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v207_typedPosition) (PSigma.mk
    _v202_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))) (PSigma.snd _v203_rightPosition)))))))) _v194_tailInnerIndex ((fun (_v208_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v208_typedPosition) (PSigma.mk
    _v193_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v209_tailInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v4_inner (fun (_v210_baseInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v211_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v212_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v213_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v213_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v214_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v214_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v211_tailInner))) (PSigma.fst _v212_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v215_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v215_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v216_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v216_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v211_tailInner))) (PSigma.snd _v212_leftPosition)))))))) _v209_tailInnerIndex ((fun
    (_v217_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v217_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v210_baseInnerIndex))) ((fun (_v218_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v219_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v220_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v220_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v221_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v221_typedPosition) (PSigma.mk _v218_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v219_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v222_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v222_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v223_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v223_typedPosition) (PSigma.mk
    _v218_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))) (PSigma.snd _v219_rightPosition)))))))) _v209_tailInnerIndex ((fun (_v224_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v224_typedPosition) (PSigma.mk
    _v210_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPolynomialAlgebra.splitPolynomialProductSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner _v4_inner (fun
    (_v225_tailInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v226_baseInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v227_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v228_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v229_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v229_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v230_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v230_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v227_tailInner))) (PSigma.fst _v228_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v231_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v231_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v232_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v232_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v227_tailInner))) (PSigma.snd _v228_leftPosition)))))))) _v225_tailInnerIndex ((fun
    (_v233_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v233_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v226_baseInnerIndex))) ((fun (_v234_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v235_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v236_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v236_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v237_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v237_typedPosition) (PSigma.mk _v234_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v235_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v238_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v238_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v239_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v239_typedPosition) (PSigma.mk
    _v234_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))) (PSigma.snd _v235_rightPosition)))))))) _v225_tailInnerIndex ((fun (_v240_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v240_typedPosition) (PSigma.mk
    _v226_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v241_tailInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v4_inner (fun (_v242_baseInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v243_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v244_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v245_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v245_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v246_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v246_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v243_tailInner))) (PSigma.fst _v244_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v247_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v247_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v248_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v248_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v243_tailInner))) (PSigma.snd _v244_leftPosition)))))))) _v241_tailInnerIndex ((fun
    (_v249_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v249_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v242_baseInnerIndex))) ((fun (_v250_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v251_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v252_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v252_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v253_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v253_typedPosition) (PSigma.mk _v250_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v251_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v254_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v254_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v255_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v255_typedPosition) (PSigma.mk
    _v250_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))) (PSigma.snd _v251_rightPosition)))))))) _v241_tailInnerIndex ((fun (_v256_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v256_typedPosition) (PSigma.mk
    _v242_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v4_inner (fun (_v257_baseInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v258_tailInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v259_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v260_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v261_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v261_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v262_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v262_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v259_tailInner))) (PSigma.fst _v260_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v263_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v263_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v264_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v264_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v259_tailInner))) (PSigma.snd _v260_leftPosition)))))))) _v258_tailInnerIndex ((fun
    (_v265_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v265_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v257_baseInnerIndex))) ((fun (_v266_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v267_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v268_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v268_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v269_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v269_typedPosition) (PSigma.mk _v266_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v267_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v270_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v270_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v271_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v271_typedPosition) (PSigma.mk
    _v266_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))) (PSigma.snd _v267_rightPosition)))))))) _v258_tailInnerIndex ((fun (_v272_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v272_typedPosition) (PSigma.mk
    _v257_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column)))))))))) (swapPolynomialSums _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner _v4_inner (fun
    (_v273_tailInnerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v274_baseInnerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v275_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v276_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v277_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v277_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v278_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v278_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v275_tailInner))) (PSigma.fst _v276_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v279_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v279_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v280_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v280_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v9_row)) _v275_tailInner))) (PSigma.snd _v276_leftPosition)))))))) _v273_tailInnerIndex ((fun
    (_v281_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v281_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    _v9_row)) _v274_baseInnerIndex))) ((fun (_v282_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))
    => (fun (_v283_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v284_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v284_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v285_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v285_typedPosition) (PSigma.mk _v282_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v10_column))))) (PSigma.fst
    _v283_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v286_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v286_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v287_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v287_typedPosition) (PSigma.mk
    _v282_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))) (PSigma.snd _v283_rightPosition)))))))) _v273_tailInnerIndex ((fun (_v288_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v288_typedPosition) (PSigma.mk
    _v274_baseInnerIndex (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v10_column))))))))))))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockFoldPolynomials

end
