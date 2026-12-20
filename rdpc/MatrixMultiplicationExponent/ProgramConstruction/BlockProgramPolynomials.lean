import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.PaddingPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials

def initializedValues (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_constants
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_constantValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constants)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputs) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_constants _v4_inputs)) :=
  (fun (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_constants _v4_inputs))) => (xmlSumElim% ((fun (_v7_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_constants)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputs (_v5_constantValues
    _v7_constantIndex)))) ((fun (_v8_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v4_inputs _v8_inputIndex)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_constants _v4_inputs _v6_index))))

theorem initializeBlockInputsPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_constantValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v3_constants)) : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.FramePolynomials _v1_F
    _v2_ring _v3_constants _v4_inputs rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_constantValues
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v3_constants _v4_inputs)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_constants _v4_inputs)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs)
    (initializedValues _v1_F _v2_ring _v3_constants _v4_inputs _v5_constantValues)) :=
  (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.collectRegisterPolynomials _v1_F _v2_ring
    _v3_constants _v4_inputs rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_constantValues
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v3_constants _v4_inputs)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_constants _v4_inputs) (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_constants
    _v4_inputs))) => (fun (_v7_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v7_hostCount)) => (fun
    (_v9_embed : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_hostCount) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (xmlSumElim% ((fun (_v10_literal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v3_constants _v4_inputs _v7_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v3_constants _v4_inputs _v7_hostCount
    _v8_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v3_constants _v4_inputs _v7_hostCount)
    _v10_literal)))) ((fun (_v11_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v3_constants _v4_inputs _v7_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v3_constants _v4_inputs _v7_hostCount
    _v8_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v3_constants _v4_inputs _v7_hostCount)
    _v11_input)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_constants _v4_inputs _v6_index)))))))
    (initializedValues _v1_F _v2_ring _v3_constants _v4_inputs _v5_constantValues) (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_constants
    _v4_inputs))) => (fun (_v13_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v13_hostCount)) => (fun
    (_v15_embed : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v13_hostCount) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v16_preserves :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F _v4_inputs
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial
    _v1_F _v2_ring _v3_constants _v4_inputs rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_constantValues
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v3_constants _v4_inputs)) _v13_hostCount
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v13_hostCount
    _v5_constantValues _v14_program) _v15_embed)) => (xmlSumRec% ((fun (_v31_choice : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)))) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.FramePolynomials _v1_F _v2_ring
    _v3_constants _v4_inputs _v13_hostCount _v5_constantValues _v14_program (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumElim% ((fun (_v32_literal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v3_constants _v4_inputs _v13_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v3_constants _v4_inputs _v13_hostCount
    _v14_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v3_constants _v4_inputs _v13_hostCount)
    _v32_literal)))) ((fun (_v33_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v3_constants _v4_inputs _v13_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v3_constants _v4_inputs _v13_hostCount
    _v14_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v3_constants _v4_inputs _v13_hostCount)
    _v33_input)))) (_v31_choice)) (fun (_v34_newOutput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (xmlSumElim% ((fun (_v35_literal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputs (_v5_constantValues _v35_literal))))
    ((fun (_v36_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v4_inputs _v36_input))) (_v31_choice))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v3_constants _v4_inputs _v12_index)) ((fun (_v17_literal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) => (And.intro (fun (_v18_previousRegister :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_hostCount)) => rfl) (fun (_v19_newOutput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v20_outputPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    ((fun (_v21_literal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v3_constants _v4_inputs _v13_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v3_constants _v4_inputs _v13_hostCount
    _v14_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v3_constants _v4_inputs _v13_hostCount)
    _v21_literal))) _v17_literal)) _v5_constantValues (PSigma.fst (PSigma.snd ((fun (_v22_literal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v3_constants _v4_inputs _v13_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v3_constants _v4_inputs _v13_hostCount
    _v14_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v3_constants _v4_inputs _v13_hostCount)
    _v22_literal))) _v17_literal)))) ((PSigma.snd (PSigma.snd (PSigma.snd ((fun (_v23_literal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v3_constants _v4_inputs _v13_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v3_constants _v4_inputs _v13_hostCount
    _v14_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v3_constants _v4_inputs _v13_hostCount)
    _v23_literal))) _v17_literal)))) _v20_outputPosition)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F
    _v2_ring _v4_inputs (_v5_constantValues _v17_literal))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputs (_v5_constantValues _v17_literal)))
    _v19_newOutput (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique _v19_newOutput)))))) ((fun (_v24_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) => (And.intro (fun (_v25_previousRegister :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_hostCount)) => rfl) (fun (_v26_newOutput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v27_outputPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    ((fun (_v28_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v3_constants _v4_inputs _v13_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v3_constants _v4_inputs _v13_hostCount
    _v14_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v3_constants _v4_inputs _v13_hostCount)
    _v28_input))) _v24_input)) _v5_constantValues (PSigma.fst (PSigma.snd ((fun (_v29_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v3_constants _v4_inputs _v13_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v3_constants _v4_inputs _v13_hostCount
    _v14_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v3_constants _v4_inputs _v13_hostCount)
    _v29_input))) _v24_input)))) ((PSigma.snd (PSigma.snd (PSigma.snd ((fun (_v30_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v3_constants _v4_inputs _v13_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v3_constants _v4_inputs _v13_hostCount
    _v14_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v3_constants _v4_inputs _v13_hostCount)
    _v30_input))) _v24_input)))) _v27_outputPosition)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F
    _v2_ring _v4_inputs _v24_input))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring
    _v4_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v4_inputs _v24_input)) _v26_newOutput
    (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique _v26_newOutput)))))))))))))

theorem initialConstantPolynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_constantValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v3_constants)) (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))
    _v5_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))))
    ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v3_constants _v4_inputs (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v6_index))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputs
    (_v5_constantValues _v6_index))) :=
  (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    _v3_constants _v4_inputs (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v3_constants _v4_inputs (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v6_index)))) (fun (_v7_variant : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))
    _v5_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))))
    ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v3_constants _v4_inputs (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v6_index))))) (xmlSumElim% ((fun (_v8_literal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_constants)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputs (_v5_constantValues
    _v8_literal)))) ((fun (_v9_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v4_inputs _v9_input))) (_v7_variant))))
    ((And.right (initializeBlockInputsPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_constantValues))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v3_constants _v4_inputs (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v6_index)))) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) (_v6_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin _v3_constants _v4_inputs (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v6_index))))

theorem initialInputPolynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_constantValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v3_constants)) (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))
    _v5_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))))
    ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v3_constants _v4_inputs (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v6_index))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v4_inputs
    _v6_index)) :=
  (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    _v3_constants _v4_inputs (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v3_constants _v4_inputs (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v6_index)))) (fun (_v7_variant : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))
    _v5_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))))
    ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v3_constants _v4_inputs (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v6_index))))) (xmlSumElim% ((fun (_v8_literal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_constants)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputs (_v5_constantValues
    _v8_literal)))) ((fun (_v9_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v4_inputs _v9_input))) (_v7_variant))))
    ((And.right (initializeBlockInputsPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_constantValues))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v3_constants _v4_inputs (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v6_index)))) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)) (_v6_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin _v3_constants _v4_inputs (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v6_index))))

abbrev FixedMatrixCorrect (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_constantValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v3_constants)) (_v8_program : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.FixedMatrixProgram
    _v3_constants _v4_rows _v5_inner _v6_columns)) : Prop :=
  ((∀ (_v9_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rows)), ((∀ (_v10_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_columns)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v4_rows _v5_inner _v6_columns)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v4_rows _v5_inner _v6_columns) (PSigma.fst _v8_program)
    _v7_constantValues (PSigma.fst (PSigma.snd _v8_program))) ((PSigma.snd (PSigma.snd _v8_program)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rows _v6_columns))) (PSigma.mk _v9_row _v10_column))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring _v4_rows _v5_inner _v6_columns _v9_row
    _v10_column))) : Prop)) : Prop)

theorem substituteMatrixPolynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v6_targetVariables)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) (_v8_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) (_v9_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_columns)) : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v6_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v8_row
    _v9_column)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v6_targetVariables _v4_inner (fun
    (_v10_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v6_targetVariables (_v7_images
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v10_innerIndex))
    (_v7_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v10_innerIndex
    _v9_column)))))) :=
  (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v6_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v8_row
    _v9_column)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v6_targetVariables _v4_inner (fun
    (_v11_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v11_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v11_innerIndex _v9_column))))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v6_targetVariables _v4_inner (fun
    (_v12_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v6_targetVariables (_v7_images
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v12_innerIndex))
    (_v7_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v12_innerIndex
    _v9_column))))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.PaddingPolynomials.substitute_polynomial_sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables
    _v7_images _v4_inner (fun (_v13_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v13_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v13_innerIndex _v9_column)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.polynomialSumCongr _v1_F _v2_ring
    _v6_targetVariables _v4_inner (fun (_v14_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v14_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v14_innerIndex _v9_column)))))
    (fun (_v15_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v6_targetVariables (_v7_images
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v15_innerIndex))
    (_v7_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v15_innerIndex
    _v9_column)))) (fun (_v16_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring _v6_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v16_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v16_innerIndex _v9_column))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v6_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v16_innerIndex)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v16_innerIndex _v9_column))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v6_targetVariables (_v7_images
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v16_innerIndex))
    (_v7_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v16_innerIndex
    _v9_column))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v16_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v16_innerIndex _v9_column)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring _v6_targetVariables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v16_innerIndex)))
    (_v7_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row
    _v16_innerIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v16_innerIndex _v9_column)))
    (_v7_images (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v16_innerIndex
    _v9_column)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v16_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v6_targetVariables _v7_images
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v16_innerIndex _v9_column)))))))

theorem unitMatrixProgramCorrect (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_constantValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constants)) : (FixedMatrixCorrect _v1_F _v2_ring _v3_constants
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v4_constantValues (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.unitMatrixProgram _v3_constants)) :=
  (fun (_v5_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v6_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v7_columnReplacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.unitMatrixProgram _v3_constants)) _v4_constantValues
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.unitMatrixProgram
    _v3_constants)))) ((PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.unitMatrixProgram _v3_constants))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk
    _v5_row _v7_columnReplacement)))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_row
    _v7_columnReplacement))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v8_rowReplacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.unitMatrixProgram _v3_constants)) _v4_constantValues
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.unitMatrixProgram
    _v3_constants)))) ((PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.unitMatrixProgram _v3_constants))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk
    _v8_rowReplacement (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v8_rowReplacement (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_zero _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v5_row
    (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique _v5_row)) _v6_column
    (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique _v6_column))))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials

end
