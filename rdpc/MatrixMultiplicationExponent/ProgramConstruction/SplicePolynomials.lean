import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.PaddingPolynomials
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.SplicePolynomials

abbrev SplicedPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_templateConstants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_templateInputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_templateCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_host : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v5_hostCount))
    (_v10_template : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v6_templateConstants
    _v7_templateInputs _v8_templateCount)) (_v11_hostValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_constants)) (_v12_templateValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_templateConstants))
    (_v13_inputMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_hostCount) _v7_templateInputs)) (_v14_frame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v8_templateCount)) : Prop :=
  (And ((∀ (_v15_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)),
    (((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v14_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v14_frame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v14_frame)))
    _v15_oldIndex)) = ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    _v4_inputs _v5_hostCount _v11_hostValues _v9_host) _v15_oldIndex))) : Prop) ((∀ (_v16_templateIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v14_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v14_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v14_frame)))
    _v16_templateIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs
    _v4_inputs (fun (_v17_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v17_inputIndex)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v16_templateIndex)))) : Prop))

theorem spliceStepPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_templateConstants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_templateInputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_templateCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_host : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v5_hostCount))
    (_v10_template : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v6_templateConstants
    _v7_templateInputs _v8_templateCount)) (_v11_hostValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_constants)) (_v12_templateValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_templateConstants))
    (_v13_inputMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_hostCount) _v7_templateInputs)) (_v14_constantMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount) _v6_templateConstants)) (_v16_literalCorrect : ((∀
    (_v15_literal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateConstants)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v14_constantMap _v15_literal)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F
    _v2_ring _v4_inputs (_v12_templateValues _v15_literal)))) : Prop)) (_v17_frame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v8_templateCount)) (_v18_semanticProof : (SplicedPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v9_host _v10_template _v11_hostValues _v12_templateValues
    _v13_inputMap _v17_frame)) (_v19_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v6_templateConstants
    _v7_templateInputs _v8_templateCount)) : (SplicedPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v9_host
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template _v19_gate) _v11_hostValues _v12_templateValues _v13_inputMap
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame _v19_gate)) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.dttRec_Gate _v6_templateConstants _v7_templateInputs _v8_templateCount
    (fun (_v20_gateCase : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v6_templateConstants _v7_templateInputs
    _v8_templateCount)) => (SplicedPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v9_host
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template _v20_gateCase) _v11_hostValues _v12_templateValues _v13_inputMap
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame _v20_gateCase))) (fun
    (_v21_literal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateConstants)) => (And.intro (And.left
    _v18_semanticProof) (fun (_v22_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount))) => (xmlSumElim% ((fun (_v23_headEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v8_templateCount) = _v22_register)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v8_templateCount) (fun (_v24_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount)))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v6_templateConstants _v7_templateInputs
    _v8_templateCount) _v21_literal))) _v11_hostValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v6_templateConstants _v7_templateInputs
    _v8_templateCount) _v21_literal))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v6_templateConstants _v7_templateInputs
    _v8_templateCount) _v21_literal))))) _v24_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F
    _v2_ring _v7_templateInputs _v4_inputs (fun (_v25_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_templateInputs)) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    _v4_inputs _v5_hostCount _v11_hostValues _v9_host) (_v13_inputMap _v25_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v12_templateValues
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v6_templateConstants
    _v7_templateInputs _v8_templateCount) _v21_literal))) _v24_replacement)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v14_constantMap _v21_literal)) (fun (_v26_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs _v26_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v27_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v27_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F
    _v2_ring _v7_templateInputs (_v12_templateValues _v21_literal)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v14_constantMap _v21_literal)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F
    _v2_ring _v4_inputs (_v12_templateValues _v21_literal)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F
    _v2_ring _v7_templateInputs _v4_inputs (fun (_v28_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_templateInputs)) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    _v4_inputs _v5_hostCount _v11_hostValues _v9_host) (_v13_inputMap _v28_input)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v7_templateInputs (_v12_templateValues
    _v21_literal))) (_v16_literalCorrect _v21_literal) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm
    _v1_F _v2_ring _v4_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs
    _v4_inputs (fun (_v29_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v29_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F
    _v2_ring _v7_templateInputs (_v12_templateValues _v21_literal))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant
    _v1_F _v2_ring _v4_inputs (_v12_templateValues _v21_literal))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_constant _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun
    (_v30_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v30_input))) (_v12_templateValues _v21_literal))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_frame)))
    (_v14_constantMap _v21_literal))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_frame)))
    (_v14_constantMap _v21_literal))) (fun (_v31_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F _v4_inputs)) => (@Eq (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v31_polynomial
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_frame)))
    (_v14_constantMap _v21_literal))))) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs _v5_hostCount _v11_hostValues _v9_host) (_v14_constantMap _v21_literal)) ((And.left
    _v18_semanticProof) (_v14_constantMap _v21_literal)))) _v22_register _v23_headEquality))) ((fun (_v33_tailView : (PSigma (fun
    (_v32_previousIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_templateCount _v32_previousIndex) = _v22_register)))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_templateCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_templateCount (PSigma.fst _v33_tailView)) (fun
    (_v34_replacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_templateCount))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v6_templateConstants _v7_templateInputs
    _v8_templateCount) _v21_literal))) _v11_hostValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v6_templateConstants _v7_templateInputs
    _v8_templateCount) _v21_literal))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v6_templateConstants _v7_templateInputs
    _v8_templateCount) _v21_literal))))) _v34_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F
    _v2_ring _v7_templateInputs _v4_inputs (fun (_v35_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_templateInputs)) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    _v4_inputs _v5_hostCount _v11_hostValues _v9_host) (_v13_inputMap _v35_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v12_templateValues
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v6_templateConstants
    _v7_templateInputs _v8_templateCount) _v21_literal))) _v34_replacement)))) ((fun (_v36_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => ((And.right _v18_semanticProof) _v36_previous))
    (PSigma.fst _v33_tailView)) _v22_register (PSigma.snd _v33_tailView))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v8_templateCount _v22_register)))))) (fun (_v37_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) => (And.intro (And.left _v18_semanticProof) (fun
    (_v38_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_templateCount))) => (xmlSumElim% ((fun (_v39_headEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v8_templateCount) = _v38_register)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v8_templateCount) (fun (_v40_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount)))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v37_input))) _v11_hostValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v37_input))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v37_input))))) _v40_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    _v7_templateInputs _v4_inputs (fun (_v41_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v41_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v12_templateValues
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v6_templateConstants
    _v7_templateInputs _v8_templateCount) _v37_input))) _v40_replacement)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v37_input)) (fun (_v42_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs _v42_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v43_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v43_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F
    _v2_ring _v7_templateInputs _v37_input)))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F
    _v2_ring _v4_inputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    _v4_inputs _v5_hostCount _v11_hostValues _v9_host) (_v13_inputMap _v37_input))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v37_input)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F
    _v2_ring _v7_templateInputs _v4_inputs (fun (_v44_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_templateInputs)) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    _v4_inputs _v5_hostCount _v11_hostValues _v9_host) (_v13_inputMap _v44_input)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v7_templateInputs _v37_input))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v37_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm
    _v1_F _v2_ring _v4_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs
    _v4_inputs (fun (_v45_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v45_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F
    _v2_ring _v7_templateInputs _v37_input)) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs _v5_hostCount _v11_hostValues _v9_host) (_v13_inputMap _v37_input))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_variable _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun
    (_v46_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v46_input))) _v37_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_frame)))
    (_v13_inputMap _v37_input))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_frame)))
    (_v13_inputMap _v37_input))) (fun (_v47_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputs)) => (@Eq (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v47_polynomial
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v17_frame)))
    (_v13_inputMap _v37_input))))) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v3_constants _v4_inputs _v5_hostCount _v11_hostValues _v9_host) (_v13_inputMap _v37_input)) ((And.left _v18_semanticProof)
    (_v13_inputMap _v37_input)))) _v38_register _v39_headEquality))) ((fun (_v49_tailView : (PSigma (fun (_v48_previousIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_templateCount _v48_previousIndex) = _v38_register)))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_templateCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_templateCount (PSigma.fst _v49_tailView)) (fun
    (_v50_replacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_templateCount))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v37_input))) _v11_hostValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v37_input))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v37_input))))) _v50_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    _v7_templateInputs _v4_inputs (fun (_v51_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v51_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v12_templateValues
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v6_templateConstants
    _v7_templateInputs _v8_templateCount) _v37_input))) _v50_replacement)))) ((fun (_v52_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => ((And.right _v18_semanticProof) _v52_previous))
    (PSigma.fst _v49_tailView)) _v38_register (PSigma.snd _v49_tailView))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v8_templateCount _v38_register)))))) (fun (_v53_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => (fun (_v54_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => (And.intro (And.left _v18_semanticProof) (fun
    (_v55_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_templateCount))) => (xmlSumElim% ((fun (_v56_headEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v8_templateCount) = _v55_register)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v8_templateCount) (fun (_v57_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount)))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v53_left _v54_right))) _v11_hostValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v53_left _v54_right))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v53_left _v54_right))))) _v57_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    _v7_templateInputs _v4_inputs (fun (_v58_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v58_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v12_templateValues
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add _v6_templateConstants
    _v7_templateInputs _v8_templateCount) _v53_left _v54_right))) _v57_replacement))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v53_left)) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs
    (PSigma.fst _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v17_frame))) _v54_right))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v59_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v59_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v53_left))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v60_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v60_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v54_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v61_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v61_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v53_left)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v54_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_congr _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v53_left)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun
    (_v62_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v62_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v53_left))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v54_right)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun
    (_v63_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v63_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v54_right)) ((And.right _v18_semanticProof)
    _v53_left) ((And.right _v18_semanticProof) _v54_right)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm
    _v1_F _v2_ring _v4_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs
    _v4_inputs (fun (_v64_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v64_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v53_left)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v54_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v65_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v65_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v53_left))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v66_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v66_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v54_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_add _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun
    (_v67_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v67_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v53_left)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v54_right)))) _v55_register _v56_headEquality)))
    ((fun (_v69_tailView : (PSigma (fun (_v68_previousIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v8_templateCount)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_templateCount _v68_previousIndex) =
    _v55_register)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_templateCount (PSigma.fst _v69_tailView)) (fun (_v70_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount)))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v53_left _v54_right))) _v11_hostValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v53_left _v54_right))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v53_left _v54_right))))) _v70_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    _v7_templateInputs _v4_inputs (fun (_v71_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v71_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v12_templateValues
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add _v6_templateConstants
    _v7_templateInputs _v8_templateCount) _v53_left _v54_right))) _v70_replacement)))) ((fun (_v72_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => ((And.right _v18_semanticProof) _v72_previous))
    (PSigma.fst _v69_tailView)) _v55_register (PSigma.snd _v69_tailView))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v8_templateCount _v55_register))))))) (fun (_v73_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => (fun (_v74_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => (And.intro (And.left _v18_semanticProof) (fun
    (_v75_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_templateCount))) => (xmlSumElim% ((fun (_v76_headEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v8_templateCount) = _v75_register)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v8_templateCount) (fun (_v77_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount)))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.sub _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v73_left _v74_right))) _v11_hostValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.sub _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v73_left _v74_right))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.sub _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v73_left _v74_right))))) _v77_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    _v7_templateInputs _v4_inputs (fun (_v78_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v78_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v12_templateValues
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.sub _v6_templateConstants
    _v7_templateInputs _v8_templateCount) _v73_left _v74_right))) _v77_replacement))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v73_left)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v74_right)))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v79_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v79_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v73_left))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v80_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v80_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v81_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v81_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v73_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v7_templateInputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_congr _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v73_left)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun
    (_v82_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v82_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v73_left))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v74_right))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs
    (fun (_v83_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v83_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right))) ((And.right
    _v18_semanticProof) _v73_left) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    _v4_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v74_right))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v84_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v84_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v85_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v85_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg_congr _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v74_right)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun
    (_v86_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v86_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right)) ((And.right _v18_semanticProof)
    _v74_right)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v87_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v87_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v88_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v88_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.PaddingPolynomials.substitute_neg _v1_F _v2_ring _v7_templateInputs
    _v4_inputs (fun (_v89_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v89_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v90_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v90_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v73_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v7_templateInputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v91_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v91_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v73_left))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v92_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v92_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_add _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun
    (_v93_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v93_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v73_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v7_templateInputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v74_right))))) _v75_register _v76_headEquality)))
    ((fun (_v95_tailView : (PSigma (fun (_v94_previousIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v8_templateCount)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_templateCount _v94_previousIndex) =
    _v75_register)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_templateCount (PSigma.fst _v95_tailView)) (fun (_v96_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount)))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.sub _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v73_left _v74_right))) _v11_hostValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.sub _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v73_left _v74_right))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.sub _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v73_left _v74_right))))) _v96_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    _v7_templateInputs _v4_inputs (fun (_v97_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v97_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v12_templateValues
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.sub _v6_templateConstants
    _v7_templateInputs _v8_templateCount) _v73_left _v74_right))) _v96_replacement)))) ((fun (_v98_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => ((And.right _v18_semanticProof) _v98_previous))
    (PSigma.fst _v95_tailView)) _v75_register (PSigma.snd _v95_tailView))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v8_templateCount _v75_register))))))) (fun (_v99_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => (fun (_v100_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => (And.intro (And.left _v18_semanticProof) (fun
    (_v101_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_templateCount))) => (xmlSumElim% ((fun (_v102_headEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v8_templateCount) = _v101_register)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v8_templateCount) (fun (_v103_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount)))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v99_left _v100_right))) _v11_hostValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v99_left _v100_right))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v99_left _v100_right))))) _v103_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    _v7_templateInputs _v4_inputs (fun (_v104_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v104_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v12_templateValues
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v6_templateConstants
    _v7_templateInputs _v8_templateCount) _v99_left _v100_right))) _v103_replacement))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v99_left)) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs
    (PSigma.fst _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v17_frame))) _v100_right))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v105_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v105_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v99_left))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v106_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v106_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v100_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v107_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v107_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F
    _v2_ring _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v99_left)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v100_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v99_left)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun
    (_v108_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v108_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v99_left))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v17_frame) _v11_hostValues (PSigma.fst (PSigma.snd _v17_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v17_frame)))
    _v100_right)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs
    (fun (_v109_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v109_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v100_right)) ((And.right _v18_semanticProof)
    _v99_left) ((And.right _v18_semanticProof) _v100_right))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v110_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v110_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F
    _v2_ring _v7_templateInputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v99_left)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v100_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v111_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v111_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v99_left))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun (_v112_input
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v112_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v100_right)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_mul _v1_F _v2_ring _v7_templateInputs _v4_inputs (fun
    (_v113_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v113_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v99_left)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs _v8_templateCount _v12_templateValues _v10_template) _v100_right)))) _v101_register _v102_headEquality)))
    ((fun (_v115_tailView : (PSigma (fun (_v114_previousIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v8_templateCount)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_templateCount _v114_previousIndex) =
    _v101_register)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v8_templateCount (PSigma.fst _v115_tailView)) (fun (_v116_replacement
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_templateCount))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v99_left _v100_right))) _v11_hostValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v99_left _v100_right))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap _v13_inputMap _v17_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v6_templateConstants _v7_templateInputs _v8_templateCount)
    _v99_left _v100_right))))) _v116_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    _v7_templateInputs _v4_inputs (fun (_v117_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v117_input)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_templateCount) _v12_templateValues
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v6_templateConstants _v7_templateInputs)
    _v8_templateCount _v10_template ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v6_templateConstants
    _v7_templateInputs _v8_templateCount) _v99_left _v100_right))) _v116_replacement)))) ((fun (_v118_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_templateCount)) => ((And.right _v18_semanticProof) _v118_previous))
    (PSigma.fst _v115_tailView)) _v101_register (PSigma.snd _v115_tailView))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v8_templateCount _v101_register))))))) _v19_gate)

theorem spliceProgramPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_templateConstants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_templateInputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_templateCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_host : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v5_hostCount))
    (_v10_template : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v6_templateConstants
    _v7_templateInputs _v8_templateCount)) (_v11_hostValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_constants)) (_v12_templateValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_templateConstants))
    (_v13_inputMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_hostCount) _v7_templateInputs)) (_v14_constantMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount) _v6_templateConstants)) (_v16_literalCorrect : ((∀
    (_v15_literal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateConstants)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v14_constantMap _v15_literal)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F
    _v2_ring _v4_inputs (_v12_templateValues _v15_literal)))) : Prop)) : (SplicedPolynomials _v1_F _v2_ring _v3_constants
    _v4_inputs _v5_hostCount _v6_templateConstants _v7_templateInputs _v8_templateCount _v9_host _v10_template _v11_hostValues
    _v12_templateValues _v13_inputMap (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    _v3_constants _v4_inputs _v5_hostCount _v6_templateConstants _v7_templateInputs _v8_templateCount _v14_constantMap
    _v13_inputMap _v9_host _v10_template)) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.rec _v6_templateConstants _v7_templateInputs (fun
    (_v17_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v18_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v6_templateConstants _v7_templateInputs _v17_bound)) =>
    (SplicedPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_templateConstants _v7_templateInputs _v17_bound
    _v9_host _v18_program _v11_hostValues _v12_templateValues _v13_inputMap
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v17_bound _v14_constantMap _v13_inputMap _v9_host _v18_program))) (And.intro (fun
    (_v19_hostRegister : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => rfl) (fun (_v20_emptyRegister :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq
    _v1_F _v2_ring _v4_inputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v3_constants _v4_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    _v3_constants _v4_inputs _v5_hostCount _v6_templateConstants _v7_templateInputs
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_constantMap _v13_inputMap _v9_host
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v6_templateConstants _v7_templateInputs)))
    _v11_hostValues (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    _v3_constants _v4_inputs _v5_hostCount _v6_templateConstants _v7_templateInputs
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_constantMap _v13_inputMap _v9_host
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v6_templateConstants _v7_templateInputs)))))
    ((PSigma.snd (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    _v3_constants _v4_inputs _v5_hostCount _v6_templateConstants _v7_templateInputs
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_constantMap _v13_inputMap _v9_host
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v6_templateConstants _v7_templateInputs)))))
    _v20_emptyRegister)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring _v7_templateInputs
    _v4_inputs (fun (_v21_imageIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_templateInputs)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v11_hostValues _v9_host) (_v13_inputMap _v21_imageIndex)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v6_templateConstants
    _v7_templateInputs rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_templateValues
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v6_templateConstants _v7_templateInputs))
    _v20_emptyRegister))) _v20_emptyRegister))) (fun (_v22_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v23_previousProgram : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v6_templateConstants
    _v7_templateInputs _v22_previous)) => (fun (_v24_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate
    _v6_templateConstants _v7_templateInputs _v22_previous)) => (fun (_v25_induction : (SplicedPolynomials _v1_F _v2_ring
    _v3_constants _v4_inputs _v5_hostCount _v6_templateConstants _v7_templateInputs _v22_previous _v9_host _v23_previousProgram
    _v11_hostValues _v12_templateValues _v13_inputMap
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v3_constants _v4_inputs _v5_hostCount
    _v6_templateConstants _v7_templateInputs _v22_previous _v14_constantMap _v13_inputMap _v9_host _v23_previousProgram))) =>
    (spliceStepPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_templateConstants _v7_templateInputs
    _v22_previous _v9_host _v23_previousProgram _v11_hostValues _v12_templateValues _v13_inputMap _v14_constantMap
    _v16_literalCorrect (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v3_constants
    _v4_inputs _v5_hostCount _v6_templateConstants _v7_templateInputs _v22_previous _v14_constantMap _v13_inputMap _v9_host
    _v23_previousProgram) _v25_induction _v24_gate))))) _v8_templateCount _v10_template)

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.SplicePolynomials

end
