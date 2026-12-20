import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials

abbrev PreservesPolynomials (_v1_F : Type) (_v2_inputs : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v2_inputs) _v3_hostCount)) (_v5_registers :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_current : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v2_inputs) _v5_registers)) (_v7_embedding :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registers)
    _v3_hostCount)) : Prop :=
  ((∀ (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)), ((_v6_current (_v7_embedding _v8_index)) = (_v4_previous _v8_index))) : Prop)

theorem polynomialSumCongr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables) _v4_length)) (_v6_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) _v4_length)) (_v8_agreement : ((∀ (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_length)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables (_v5_left _v7_index) (_v6_right
    _v7_index))) : Prop)) : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length _v5_left)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v4_length _v6_right)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v10_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables) _v9_bound)), ((∀ (_v11_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) _v9_bound)), ((∀ (_v13_currentAgreement : ((∀ (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v9_bound)), (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables (_v10_leftValues
    _v12_index) (_v11_rightValues _v12_index))) : Prop)), (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v9_bound
    _v10_leftValues) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v9_bound
    _v11_rightValues))) : Prop)) : Prop)) : Prop)) (fun (_v14_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v15_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v17_currentAgreement : ((∀ (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables (_v14_leftValues _v16_index)
    (_v15_rightValues _v16_index))) : Prop)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F
    _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun (_v18_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v23_induction : ((∀ (_v19_leftValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) _v18_previous)), ((∀ (_v20_rightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables) _v18_previous)), ((∀
    (_v22_currentAgreement : ((∀ (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables (_v19_leftValues _v21_index)
    (_v20_rightValues _v21_index))) : Prop)), (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    _v3_variables (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v18_previous
    _v19_leftValues) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v18_previous
    _v20_rightValues))) : Prop)) : Prop)) : Prop)) => (fun (_v24_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_variables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous))) => (fun (_v25_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_variables) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous))) => (fun (_v27_currentAgreement : ((∀
    (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previous))), (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_variables
    (_v24_leftValues _v26_index) (_v25_rightValues _v26_index))) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_congr _v1_F _v2_ring _v3_variables (_v24_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous)) (_v25_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v18_previous (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v28_index))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring _v3_variables _v18_previous (fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v25_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v29_index)))) (_v27_currentAgreement
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_previous)) (_v23_induction (fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v24_leftValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v30_index))) (fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v25_rightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v31_index))) (fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_previous)) => (_v27_currentAgreement
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_previous _v32_index)))))))))) _v4_length) _v5_left _v6_right
    _v8_agreement)

abbrev FramePolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_constantValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constants)) (_v7_hostProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v5_hostCount)) (_v8_outputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_frame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs _v5_hostCount
    _v8_outputs)) (_v10_desired : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v8_outputs)) : Prop :=
  (And (PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (PSigma.fst _v9_frame)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v9_frame) _v6_constantValues (PSigma.fst (PSigma.snd _v9_frame))) (PSigma.fst (PSigma.snd (PSigma.snd _v9_frame)))) ((∀
    (_v11_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_outputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v9_frame) _v6_constantValues (PSigma.fst (PSigma.snd _v9_frame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v9_frame)))
    _v11_output)) (_v10_desired _v11_output))) : Prop))

abbrev GeneratorPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_constantValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constants)) (_v7_hostProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v5_hostCount)) (_v8_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_generator :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator _v3_constants _v4_inputs _v5_hostCount
    _v8_size)) (_v10_desired : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v8_size)) : Prop :=
  ((∀ (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_size)), ((∀ (_v12_currentCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v13_currentProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v12_currentCount)), ((∀
    (_v14_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_currentCount) _v5_hostCount)), ((∀ (_v15_preserves : (PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) _v12_currentCount (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial
    _v1_F _v2_ring _v3_constants _v4_inputs _v12_currentCount _v6_constantValues _v13_currentProgram) _v14_embedding)),
    (FramePolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v12_currentCount _v6_constantValues _v13_currentProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v9_generator
    _v11_index _v12_currentCount _v13_currentProgram _v14_embedding) (fun (_v16_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (_v10_desired _v11_index)))) : Prop)) : Prop)) : Prop)) : Prop)) :
    Prop)

theorem collectRegisterPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_constantValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constants)) (_v7_hostProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v5_hostCount)) (_v8_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_generator :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator _v3_constants _v4_inputs _v5_hostCount
    _v8_size)) (_v10_desired : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v8_size)) (_v11_generatorProof :
    (GeneratorPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram _v8_size
    _v9_generator _v10_desired)) : (FramePolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues
    _v7_hostProgram _v8_size (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v3_constants
    _v4_inputs _v5_hostCount _v8_size _v7_hostProgram _v9_generator) _v10_desired) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v12_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v13_currentGenerator : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator
    _v3_constants _v4_inputs _v5_hostCount _v12_bound)), ((∀ (_v14_currentTarget :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputs) _v12_bound)), ((∀ (_v15_currentProof : (GeneratorPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram _v12_bound _v13_currentGenerator _v14_currentTarget)), (FramePolynomials _v1_F _v2_ring
    _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram _v12_bound
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v3_constants _v4_inputs _v5_hostCount
    _v12_bound _v7_hostProgram _v13_currentGenerator) _v14_currentTarget)) : Prop)) : Prop)) : Prop)) (fun (_v16_currentGenerator
    : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator _v3_constants _v4_inputs
    _v5_hostCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v17_currentTarget :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputs) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v18_currentProof : (GeneratorPolynomials _v1_F
    _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v16_currentGenerator _v17_currentTarget)) => (And.intro (fun
    (_v19_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => rfl) (fun (_v20_emptyIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq
    _v1_F _v2_ring _v4_inputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v3_constants _v4_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    _v3_constants _v4_inputs _v5_hostCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v7_hostProgram
    _v16_currentGenerator)) _v6_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v3_constants _v4_inputs _v5_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v7_hostProgram _v16_currentGenerator)))) ((PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v3_constants _v4_inputs
    _v5_hostCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v7_hostProgram _v16_currentGenerator))))
    _v20_emptyIndex)) (_v17_currentTarget _v20_emptyIndex)) _v20_emptyIndex)))))) (fun (_v21_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v25_induction : ((∀ (_v22_currentGenerator :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator _v3_constants _v4_inputs _v5_hostCount
    _v21_previous)), ((∀ (_v23_currentTarget : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v21_previous)), ((∀ (_v24_currentProof :
    (GeneratorPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram _v21_previous
    _v22_currentGenerator _v23_currentTarget)), (FramePolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram _v21_previous
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v3_constants _v4_inputs _v5_hostCount
    _v21_previous _v7_hostProgram _v22_currentGenerator) _v23_currentTarget)) : Prop)) : Prop)) : Prop)) => (fun
    (_v26_currentGenerator : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator _v3_constants
    _v4_inputs _v5_hostCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous))) => (fun (_v27_currentTarget :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputs) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous))) => (fun (_v28_currentProof :
    (GeneratorPolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous) _v26_currentGenerator _v27_currentTarget)) => ((fun
    (_v29_tailFrame : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs
    _v5_hostCount _v21_previous)) => (fun (_v31_tailProof : (FramePolynomials _v1_F _v2_ring _v3_constants _v4_inputs
    _v5_hostCount _v6_constantValues _v7_hostProgram _v21_previous _v29_tailFrame (fun (_v30_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => (_v27_currentTarget
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_previous _v30_tailIndex))))) => ((fun (_v32_headFrame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v3_constants _v4_inputs (PSigma.fst
    _v29_tailFrame) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v34_headProof : (FramePolynomials _v1_F _v2_ring
    _v3_constants _v4_inputs (PSigma.fst _v29_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v29_tailFrame))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v32_headFrame
    (fun (_v33_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (_v27_currentTarget (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_previous))))) => ((fun (_v37_typedResult :
    (FramePolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame _v3_constants _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous) (PSigma.fst _v32_headFrame) (PSigma.fst (PSigma.snd
    _v32_headFrame)) (fun (_v35_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame))) _v35_oldIndex)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.prependTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v32_headFrame)) _v21_previous ((PSigma.snd (PSigma.snd
    (PSigma.snd _v32_headFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v36_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v32_headFrame)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame))) _v36_tailIndex))))) _v27_currentTarget)) => _v37_typedResult)
    (And.intro (fun (_v38_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v29_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v29_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v29_tailFrame))) _v38_oldIndex)) (fun (_v39_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F _v4_inputs)) => (@Eq (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_headFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame))) _v38_oldIndex))) _v39_polynomial)) ((And.left
    _v34_headProof) ((PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame))) _v38_oldIndex))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) _v38_oldIndex) ((And.left _v31_tailProof) _v38_oldIndex))) (fun (_v40_newIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous))) =>
    (xmlSumElim% ((fun (_v41_headEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_previous) =
    _v40_newIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v21_previous) (fun (_v42_replacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame _v3_constants _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous) (PSigma.fst _v32_headFrame) (PSigma.fst (PSigma.snd
    _v32_headFrame)) (fun (_v43_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame))) _v43_oldIndex)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.prependTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v32_headFrame)) _v21_previous ((PSigma.snd (PSigma.snd
    (PSigma.snd _v32_headFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v44_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v32_headFrame)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame))) _v44_tailIndex)))))) _v6_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame _v3_constants _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous) (PSigma.fst _v32_headFrame) (PSigma.fst (PSigma.snd
    _v32_headFrame)) (fun (_v45_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame))) _v45_oldIndex)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.prependTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v32_headFrame)) _v21_previous ((PSigma.snd (PSigma.snd
    (PSigma.snd _v32_headFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v46_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v32_headFrame)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame))) _v46_tailIndex)))))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame _v3_constants _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous) (PSigma.fst _v32_headFrame) (PSigma.fst (PSigma.snd
    _v32_headFrame)) (fun (_v47_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame))) _v47_oldIndex)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.prependTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v32_headFrame)) _v21_previous ((PSigma.snd (PSigma.snd
    (PSigma.snd _v32_headFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v48_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v32_headFrame)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame))) _v48_tailIndex)))))))) _v42_replacement)) (_v27_currentTarget
    _v42_replacement))) ((And.right _v34_headProof) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v40_newIndex _v41_headEquality))) ((fun (_v50_tailView : (PSigma (fun
    (_v49_previousIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_previous _v49_previousIndex) = _v40_newIndex)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_previous (PSigma.fst _v50_tailView)) (fun (_v51_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame _v3_constants _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous) (PSigma.fst _v32_headFrame) (PSigma.fst (PSigma.snd
    _v32_headFrame)) (fun (_v52_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame))) _v52_oldIndex)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.prependTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v32_headFrame)) _v21_previous ((PSigma.snd (PSigma.snd
    (PSigma.snd _v32_headFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v53_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v32_headFrame)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame))) _v53_tailIndex)))))) _v6_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame _v3_constants _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous) (PSigma.fst _v32_headFrame) (PSigma.fst (PSigma.snd
    _v32_headFrame)) (fun (_v54_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame))) _v54_oldIndex)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.prependTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v32_headFrame)) _v21_previous ((PSigma.snd (PSigma.snd
    (PSigma.snd _v32_headFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v55_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v32_headFrame)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame))) _v55_tailIndex)))))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame _v3_constants _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previous) (PSigma.fst _v32_headFrame) (PSigma.fst (PSigma.snd
    _v32_headFrame)) (fun (_v56_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame))) _v56_oldIndex)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.prependTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v32_headFrame)) _v21_previous ((PSigma.snd (PSigma.snd
    (PSigma.snd _v32_headFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v57_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v32_headFrame)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame))) _v57_tailIndex)))))))) _v51_replacement)) (_v27_currentTarget
    _v51_replacement))) ((fun (_v58_olderIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v29_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v29_tailFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v29_tailFrame))) _v58_olderIndex)) (fun (_v59_replacement : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F _v4_inputs)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    _v59_replacement (_v27_currentTarget (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_previous _v58_olderIndex))))
    ((And.right _v31_tailProof) _v58_olderIndex) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs (PSigma.fst _v32_headFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_headFrame)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v32_headFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame)))
    _v58_olderIndex))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_headFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_headFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame))) _v58_olderIndex))) (fun (_v60_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs) _v60_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_headFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_headFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame))) _v58_olderIndex))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v29_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v29_tailFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v29_tailFrame))) _v58_olderIndex)) ((And.left _v34_headProof) ((PSigma.snd (PSigma.snd (PSigma.snd _v29_tailFrame)))
    _v58_olderIndex))))) (PSigma.fst _v50_tailView)) _v40_newIndex (PSigma.snd _v50_tailView))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v21_previous _v40_newIndex)))))))) (_v26_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_previous) (PSigma.fst _v29_tailFrame) (PSigma.fst (PSigma.snd
    _v29_tailFrame)) (PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame)))) (_v28_currentProof
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_previous) (PSigma.fst _v29_tailFrame) (PSigma.fst (PSigma.snd
    _v29_tailFrame)) (PSigma.fst (PSigma.snd (PSigma.snd _v29_tailFrame))) (And.left _v31_tailProof)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v3_constants _v4_inputs _v5_hostCount
    _v21_previous _v7_hostProgram (fun (_v61_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) =>
    (_v26_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_previous _v61_tailIndex))))
    (_v25_induction (fun (_v62_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) =>
    (_v26_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_previous _v62_tailIndex))) (fun
    (_v63_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => (_v27_currentTarget
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_previous _v63_tailIndex))) (fun (_v64_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_previous)) => (fun (_v65_currentCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v66_currentProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v65_currentCount)) => (fun
    (_v67_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v65_currentCount) _v5_hostCount)) => (fun (_v68_embeddingProof : (PreservesPolynomials _v1_F _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) _v65_currentCount (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial
    _v1_F _v2_ring _v3_constants _v4_inputs _v65_currentCount _v6_constantValues _v66_currentProgram) _v67_embedding)) =>
    (_v28_currentProof (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_previous _v64_tailIndex) _v65_currentCount
    _v66_currentProgram _v67_embedding _v68_embeddingProof))))))))))))) _v8_size) _v9_generator _v10_desired _v11_generatorProof)

theorem linearFormPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_constantValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constants)) (_v7_hostProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v5_hostCount)) (_v8_terms :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount) _v8_terms)) (_v10_operands :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)
    _v8_terms)) (_v11_zeroRegister : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) (_v12_zeroCorrect :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) _v11_zeroRegister) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F
    _v2_ring _v4_inputs (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) : (FramePolynomials _v1_F
    _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v3_constants _v4_inputs _v5_hostCount
    _v8_terms _v7_hostProgram _v9_coefficients _v10_operands _v11_zeroRegister) (fun (_v13_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum
    _v1_F _v2_ring _v4_inputs _v8_terms (fun (_v14_summand : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_terms)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v9_coefficients _v14_summand))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v10_operands _v14_summand))))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v15_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v16_currentCoefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount) _v15_bound)), ((∀ (_v17_currentOperands :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)
    _v15_bound)), (FramePolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v3_constants _v4_inputs _v5_hostCount
    _v15_bound _v7_hostProgram _v16_currentCoefficients _v17_currentOperands _v11_zeroRegister) (fun (_v18_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum
    _v1_F _v2_ring _v4_inputs _v15_bound (fun (_v19_summand : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_bound)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v16_currentCoefficients _v19_summand))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v17_currentOperands _v19_summand)))))))) : Prop)) : Prop)) (fun
    (_v20_currentCoefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (fun (_v21_currentOperands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (And.intro (fun (_v22_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => rfl) (fun (_v23_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v12_zeroCorrect)))) (fun (_v24_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v29_induction : ((∀ (_v25_currentCoefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)
    _v24_previous)), ((∀ (_v26_currentOperands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount) _v24_previous)), (FramePolynomials _v1_F _v2_ring
    _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v3_constants _v4_inputs _v5_hostCount
    _v24_previous _v7_hostProgram _v25_currentCoefficients _v26_currentOperands _v11_zeroRegister) (fun (_v27_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum
    _v1_F _v2_ring _v4_inputs _v24_previous (fun (_v28_summand : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v25_currentCoefficients _v28_summand))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v26_currentOperands _v28_summand)))))))) : Prop)) : Prop)) => (fun
    (_v30_currentCoefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v24_previous))) => (fun (_v31_currentOperands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v24_previous))) => ((fun (_v32_tailFrame : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    _v3_constants _v4_inputs _v5_hostCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v37_tailProof : (FramePolynomials _v1_F _v2_ring
    _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v32_tailFrame
    (fun (_v33_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum
    _v1_F _v2_ring _v4_inputs _v24_previous (fun (_v34_summand : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) ((fun (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous)) =>
    (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v24_previous _v35_index))) _v34_summand))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) ((fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous)) =>
    (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v24_previous _v36_index))) _v34_summand))))))))
    => ((fun (_v41_typedResult : (FramePolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues
    _v7_hostProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame _v3_constants _v4_inputs _v5_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) (PSigma.fst (PSigma.snd _v32_tailFrame)) ((PSigma.fst (PSigma.snd (PSigma.snd _v32_tailFrame)))
    (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v32_tailFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) (PSigma.fst (PSigma.snd _v32_tailFrame)) ((PSigma.fst (PSigma.snd (PSigma.snd _v32_tailFrame)))
    (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v32_tailFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v38_register :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => ((PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) (PSigma.fst (PSigma.snd _v32_tailFrame)) ((PSigma.fst (PSigma.snd (PSigma.snd _v32_tailFrame)))
    (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v32_tailFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((PSigma.fst (PSigma.snd (PSigma.snd _v32_tailFrame)))
    _v38_register))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) (PSigma.fst (PSigma.snd _v32_tailFrame)) ((PSigma.fst (PSigma.snd (PSigma.snd _v32_tailFrame)))
    (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v32_tailFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v39_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum
    _v1_F _v2_ring _v4_inputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v24_previous) (fun (_v40_summand :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v24_previous))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v30_currentCoefficients _v40_summand))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v31_currentOperands _v40_summand)))))))) => _v41_typedResult) (And.intro (fun
    (_v42_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_tailFrame))) _v42_register)) (fun (_v43_register : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputs)) => (@Eq (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) (PSigma.fst (PSigma.snd _v32_tailFrame)) ((PSigma.fst (PSigma.snd (PSigma.snd _v32_tailFrame)))
    (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v32_tailFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v6_constantValues (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) (PSigma.fst (PSigma.snd _v32_tailFrame)) ((PSigma.fst (PSigma.snd (PSigma.snd _v32_tailFrame)))
    (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v32_tailFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) (PSigma.fst (PSigma.snd _v32_tailFrame)) ((PSigma.fst (PSigma.snd (PSigma.snd _v32_tailFrame)))
    (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v32_tailFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((PSigma.fst (PSigma.snd (PSigma.snd _v32_tailFrame)))
    _v42_register))) _v43_register)) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram) _v42_register) ((And.left _v37_tailProof)
    _v42_register))) (fun (_v44_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_congr _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_tailFrame))) (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v24_previous))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram) (_v31_currentOperands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v32_tailFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v45_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum
    _v1_F _v2_ring _v4_inputs _v24_previous (fun (_v46_summand : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) ((fun (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous)) =>
    (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v24_previous _v47_index))) _v46_summand))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) ((fun (_v48_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous)) =>
    (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v24_previous _v48_index))) _v46_summand))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_tailFrame))) (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v24_previous))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants
    _v4_inputs (PSigma.fst _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v24_previous))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_tailFrame))) (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))) (fun
    (_v49_replacement : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_tailFrame))) (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))))
    _v49_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_tailFrame))) (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v24_previous))) ((And.left _v37_tailProof) (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v24_previous)))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))) (fun
    (_v50_replacement : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous))))
    _v50_replacement)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v32_tailFrame) _v6_constantValues (PSigma.fst (PSigma.snd _v32_tailFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v32_tailFrame))) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v24_previous)))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v24_previous))) ((And.left _v37_tailProof) (_v31_currentOperands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v24_previous))))) ((And.right _v37_tailProof) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v3_constants _v4_inputs _v5_hostCount
    _v24_previous _v7_hostProgram (fun (_v51_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous)) =>
    (_v30_currentCoefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v24_previous _v51_index))) (fun (_v52_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous)) => (_v31_currentOperands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v24_previous _v52_index))) _v11_zeroRegister) (_v29_induction (fun
    (_v53_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous)) => (_v30_currentCoefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v24_previous _v53_index))) (fun (_v54_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v24_previous)) => (_v31_currentOperands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v24_previous _v54_index))))))))) _v8_terms) _v9_coefficients
    _v10_operands)

theorem weightedAddPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_constantValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constants)) (_v7_hostProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constants _v4_inputs _v5_hostCount))
    (_v8_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) (_v9_operand :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) (_v10_accumulator :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) : (FramePolynomials _v1_F _v2_ring _v3_constants _v4_inputs
    _v5_hostCount _v6_constantValues _v7_hostProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v3_constants _v4_inputs _v5_hostCount
    _v7_hostProgram _v8_coefficient _v9_operand _v10_accumulator) (fun (_v11_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F
    _v2_ring _v4_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) _v8_coefficient) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial
    _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram) _v9_operand))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) _v10_accumulator)))) :=
  (And.intro (fun (_v12_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_hostCount)) => rfl) (fun (_v13_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) _v8_coefficient) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial
    _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount _v6_constantValues _v7_hostProgram) _v9_operand))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs _v5_hostCount
    _v6_constantValues _v7_hostProgram) _v10_accumulator)))))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials

end
