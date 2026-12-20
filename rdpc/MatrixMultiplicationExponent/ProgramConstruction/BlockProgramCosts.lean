import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramCosts

theorem initializeBlockInputsCost (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v1_constants _v2_inputs))
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs
    _v1_constants _v2_inputs)))) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs))) (fun (_v3_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v1_constants _v2_inputs))
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs
    _v1_constants _v2_inputs)))) _v3_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs) (fun (_v4_weightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants _v2_inputs))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v5_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v1_constants _v2_inputs))
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs
    _v1_constants _v2_inputs)))) _v5_nextValue))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.collectRegistersCost _v1_constants _v2_inputs
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs) (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v1_constants _v2_inputs) (fun
    (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs))) => (fun (_v7_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v7_hostCount)) => (fun
    (_v9_embed : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_hostCount) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (xmlSumElim% ((fun (_v10_literal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_constants)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v1_constants _v2_inputs _v7_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v1_constants _v2_inputs _v7_hostCount
    _v8_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v1_constants _v2_inputs _v7_hostCount)
    _v10_literal)))) ((fun (_v11_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v1_constants _v2_inputs _v7_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v1_constants _v2_inputs _v7_hostCount
    _v8_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v1_constants _v2_inputs _v7_hostCount)
    _v11_input)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_constants _v2_inputs _v6_index))))))) (fun
    (_v12_weightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_constants _v2_inputs))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs))) => (fun (_v14_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v14_hostCount)) => (fun
    (_v16_embed : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v14_hostCount) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (xmlSumRec% ((fun (_v19_choice : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_inputs)))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (xmlSumElim% ((fun (_v20_literal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_constants)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v1_constants _v2_inputs _v14_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v1_constants _v2_inputs _v14_hostCount
    _v15_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v1_constants _v2_inputs _v14_hostCount)
    _v20_literal)))) ((fun (_v21_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v1_constants _v2_inputs _v14_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v1_constants _v2_inputs _v14_hostCount
    _v15_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v1_constants _v2_inputs _v14_hostCount)
    _v21_input)))) (_v19_choice))) (PSigma.fst (PSigma.snd (xmlSumElim% ((fun (_v22_literal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_constants)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v1_constants _v2_inputs _v14_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v1_constants _v2_inputs _v14_hostCount
    _v15_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v1_constants _v2_inputs _v14_hostCount)
    _v22_literal)))) ((fun (_v23_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v1_constants _v2_inputs _v14_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v1_constants _v2_inputs _v14_hostCount
    _v15_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v1_constants _v2_inputs _v14_hostCount)
    _v23_input)))) (_v19_choice))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v14_hostCount _v15_program)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    _v1_constants _v2_inputs _v13_index)) ((fun (_v17_literal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_constants))
    => rfl)) ((fun (_v18_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_inputs)) => rfl))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants _v2_inputs))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants _v2_inputs) (fun (_v24_weightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v25_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs) (fun (_v26_weightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants _v2_inputs))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v25_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants _v2_inputs))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.sumNatConstant
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants _v2_inputs)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs)) (fun (_v27_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs))) (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v27_replacement))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs))))

theorem extendMatrixProgramCost (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_tailRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_lowerProgram :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.FixedMatrixProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))) _v5_tailRows _v6_tailInner
    _v7_tailColumns)) : ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) _v4_rank)) :=
  ((fun (_v9_inputFrame : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))) => (fun (_v10_inputCost :
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame))) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) _v4_rank)) (fun (_v11_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) _v4_rank (fun (_v12_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (fun (_v13_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v1_rows _v2_inner _v3_columns _v4_rank
    _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v12_term _v13_currentState)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v14_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v14_register) (fun (_v15_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) _v4_rank (fun (_v16_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (fun (_v17_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v1_rows _v2_inner _v3_columns _v4_rank
    _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v16_term _v17_currentState)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v18_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v18_register) (fun (_v19_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))))) _v11_nextValue))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v20_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v20_register) (fun (_v21_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v22_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v22_register) (fun (_v23_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) _v4_rank)) (fun (_v24_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) _v4_rank (fun (_v25_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (fun (_v26_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v1_rows _v2_inner _v3_columns _v4_rank
    _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v25_term _v26_currentState)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v27_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v27_register) (fun (_v28_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) _v4_rank (fun (_v29_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (fun (_v30_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v1_rows _v2_inner _v3_columns _v4_rank
    _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v29_term _v30_currentState)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v31_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v31_register) (fun (_v32_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))))) _v24_nextValue))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v33_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v33_register) (fun (_v34_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v35_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v35_register) (fun (_v36_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v4_rank (fun (_v37_termWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))))))) (fun (_v38_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) _v4_rank (fun (_v39_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (fun (_v40_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v1_rows _v2_inner _v3_columns _v4_rank
    _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v39_term _v40_currentState)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v41_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v41_register) (fun (_v42_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) _v4_rank (fun (_v43_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (fun (_v44_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v1_rows _v2_inner _v3_columns _v4_rank
    _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v43_term _v44_currentState)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v45_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v45_register) (fun (_v46_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))))) _v38_nextValue))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.foldIndicesCost
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) _v4_rank (fun (_v47_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v47_currentState) (PSigma.fst
    (PSigma.snd _v47_currentState)))) (fun (_v48_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (fun
    (_v49_currentState : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v1_rows _v2_inner _v3_columns _v4_rank
    _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v48_term _v49_currentState))) (fun
    (_v50_termWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))))) (fun (_v51_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (fun
    (_v52_currentState : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((fun (_v53_prepared :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => (fun
    (_v57_preparationCost : ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v53_prepared) (PSigma.fst
    (PSigma.snd _v53_prepared))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (fun (_v54_inputWeight
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows
    _v6_tailInner _v7_tailColumns))) => (xmlSumElim% ((fun (_v55_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))) ((fun (_v56_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v54_inputWeight)))))))) =>
    ((fun (_v58_spliced : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v53_prepared) (PSigma.fst
    _v8_lowerProgram))) => (fun (_v59_spliceCost : ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced) (PSigma.fst
    (PSigma.snd _v58_spliced))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v53_prepared) (PSigma.fst
    (PSigma.snd _v53_prepared))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (fun (_v60_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))))) _v60_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (fun (_v61_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))))) _v61_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (fun (_v62_inputWeight
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows
    _v6_tailInner _v7_tailColumns))) => (xmlSumElim% ((fun (_v63_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))) ((fun (_v64_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v62_inputWeight))))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (fun (_v65_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))))) _v65_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v53_prepared) (PSigma.fst
    (PSigma.snd _v53_prepared))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (fun (_v66_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))))) _v66_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced) (PSigma.fst
    (PSigma.snd _v58_spliced))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (fun (_v67_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))))) _v67_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced) (PSigma.fst
    (PSigma.snd _v58_spliced))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (fun (_v68_outputWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v69_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced))))) _v69_nextValue))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.collectRegistersCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v58_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v51_term _v52_currentState
    _v53_prepared _v58_spliced) (fun (_v70_outputWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v71_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => (fun (_v72_currentCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v73_currentProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v72_currentCount)) => (fun
    (_v74_currentEmbedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v72_currentCount) (PSigma.fst _v58_spliced))) => ((fun (_v75_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))) => ((fun (_v76_rowPair : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_tailRows
    _v1_rows)) => ((fun (_v77_columnPair : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailColumns _v3_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.weightedAddCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v72_currentCount _v73_currentProgram
    (_v74_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v58_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v53_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v1_rows _v2_inner _v3_columns _v4_rank
    _v51_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v1_rows _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v3_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows
    _v3_columns))) (PSigma.mk (PSigma.snd _v76_rowPair) (PSigma.snd _v77_columnPair))))))))))))))) (_v74_currentEmbedding
    ((PSigma.snd (PSigma.snd (PSigma.snd _v58_spliced))) ((PSigma.snd (PSigma.snd _v8_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows _v7_tailColumns))) (PSigma.mk (PSigma.fst
    _v76_rowPair) (PSigma.fst _v77_columnPair)))))) (_v74_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v58_spliced)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v53_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v52_currentState)))
    _v71_output)))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailColumns _v3_columns))
    (PSigma.snd _v75_position)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows
    _v1_rows)) (PSigma.fst _v75_position)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))) _v71_output))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced) (PSigma.fst
    (PSigma.snd _v58_spliced))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)) (fun (_v78_outputWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v79_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced) (PSigma.fst
    (PSigma.snd _v58_spliced))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (fun (_v80_outputWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced) (PSigma.fst
    (PSigma.snd _v58_spliced))) _v79_replacement))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.sumNatConstant
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v53_prepared) (PSigma.fst
    (PSigma.snd _v53_prepared))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced) (PSigma.fst
    (PSigma.snd _v58_spliced))) (fun (_v81_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v58_spliced) (PSigma.fst
    (PSigma.snd _v58_spliced))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v81_replacement
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v53_prepared) (PSigma.fst
    (PSigma.snd _v53_prepared))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) _v59_spliceCost))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (fun (_v82_inputWeight
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows
    _v6_tailInner _v7_tailColumns))) => (xmlSumElim% ((fun (_v83_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))) ((fun (_v84_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v82_inputWeight))))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v53_prepared) (PSigma.fst
    (PSigma.snd _v53_prepared))) (fun (_v85_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v53_prepared) (PSigma.fst
    (PSigma.snd _v53_prepared))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v85_replacement
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (fun (_v86_inputWeight
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows
    _v6_tailInner _v7_tailColumns))) => (xmlSumElim% ((fun (_v87_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))) ((fun (_v88_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v86_inputWeight))))))
    _v57_preparationCost)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows
    _v6_tailInner _v7_tailColumns) (fun (_v89_inputWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => (xmlSumElim%
    ((fun (_v90_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows
    _v2_inner)))) ((fun (_v91_rightWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v89_inputWeight))))) (fun
    (_v92_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (fun (_v93_inputWeight
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows
    _v6_tailInner _v7_tailColumns))) => (xmlSumElim% ((fun (_v94_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))) ((fun (_v95_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v93_inputWeight))))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) _v92_replacement) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns) (fun (_v96_rightWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))) (fun (_v97_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows
    _v6_tailInner _v7_tailColumns) (fun (_v98_inputWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => (xmlSumElim%
    ((fun (_v99_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows
    _v2_inner)))) ((fun (_v100_rightWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v98_inputWeight)))))
    _v97_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (fun (_v101_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (fun (_v102_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))) (fun (_v103_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows
    _v6_tailInner _v7_tailColumns) (fun (_v104_inputWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => (xmlSumElim%
    ((fun (_v105_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows
    _v2_inner)))) ((fun (_v106_rightWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v104_inputWeight)))))
    _v103_nextValue)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.sumNatSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (fun (_v107_leftWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) (fun (_v108_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns) (fun (_v109_rightWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner) (fun (_v110_leftWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))) (fun (_v111_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner) (fun (_v112_leftWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (fun (_v113_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v111_replacement (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns) (fun (_v114_rightWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.sumNatConstant
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (fun (_v115_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)))) (fun (_v116_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (fun (_v117_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner)) _v116_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.sumNatConstant
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (fun (_v118_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v118_replacement
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState) (PSigma.fst
    (PSigma.snd _v52_currentState))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))))))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v53_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (fun (_v119_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v53_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    (_v119_constantIndex))))))) (fun (_v120_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => (xmlSumElim%
    ((fun (_v121_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_tailRows _v6_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v53_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v5_tailRows _v6_tailInner))) (PSigma.mk (PSigma.fst _v121_leftPosition) (PSigma.snd _v121_leftPosition))))))))) ((fun
    (_v122_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailInner _v7_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v53_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailInner _v7_tailColumns))) (PSigma.mk (PSigma.fst _v122_rightPosition) (PSigma.snd _v122_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v5_tailRows _v6_tailInner _v7_tailColumns))
    _v120_subInput)))) (PSigma.fst (PSigma.snd _v53_prepared)) (PSigma.fst (PSigma.snd _v8_lowerProgram)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.spliceProgramCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v53_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (fun (_v123_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v53_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    (_v123_constantIndex))))))) (fun (_v124_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => (xmlSumElim%
    ((fun (_v125_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_tailRows _v6_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v53_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v5_tailRows _v6_tailInner))) (PSigma.mk (PSigma.fst _v125_leftPosition) (PSigma.snd _v125_leftPosition))))))))) ((fun
    (_v126_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailInner _v7_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v53_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailInner _v7_tailColumns))) (PSigma.mk (PSigma.fst _v126_rightPosition) (PSigma.snd _v126_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v5_tailRows _v6_tailInner _v7_tailColumns))
    _v124_subInput)))) (PSigma.fst (PSigma.snd _v53_prepared)) (PSigma.fst (PSigma.snd _v8_lowerProgram))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    (PSigma.snd _v52_currentState)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.inputCombinationGenerator
    _v1_rows _v2_inner _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v9_inputFrame _v51_term
    _v52_currentState)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.collectRegistersCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v52_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    (PSigma.snd _v52_currentState)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.inputCombinationGenerator
    _v1_rows _v2_inner _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v9_inputFrame _v51_term _v52_currentState)
    (fun (_v127_inputWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => (xmlSumElim%
    ((fun (_v128_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows
    _v2_inner)))) ((fun (_v129_rightWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v127_inputWeight)))) (fun
    (_v130_lowerInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => (fun
    (_v131_currentCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v132_currentProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v131_currentCount)) => (fun
    (_v133_currentEmbedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v131_currentCount) (PSigma.fst _v52_currentState))) => (xmlSumRec% ((fun
    (_v146_inputCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (xmlSumElim% ((fun
    (_v147_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner))) => ((fun (_v148_tailLeft : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_tailRows
    _v6_tailInner)) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v131_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) _v132_currentProgram (fun (_v149_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) =>
    ((fun (_v150_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v1_rows _v2_inner)) =>
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v1_rows _v2_inner _v3_columns _v4_rank
    _v51_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v1_rows _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner))) (PSigma.mk (PSigma.fst
    _v150_blockPosition) (PSigma.snd _v150_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner)) _v149_factorIndex))) (fun
    (_v151_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v2_inner))) => ((fun (_v152_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v1_rows
    _v2_inner)) => (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows _v1_rows))) (PSigma.mk (PSigma.fst _v148_tailLeft)
    (PSigma.fst _v152_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailInner _v2_inner))) (PSigma.mk (PSigma.snd _v148_tailLeft) (PSigma.snd _v152_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner)) _v151_factorIndex)))
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows _v6_tailInner)) _v147_leftIndex)))) ((fun
    (_v153_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) => ((fun (_v154_tailRight : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailInner _v7_tailColumns)) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v131_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) _v132_currentProgram (fun (_v155_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)))
    => ((fun (_v156_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v2_inner _v3_columns)) =>
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v1_rows _v2_inner _v3_columns _v4_rank
    _v51_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v1_rows _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns))) (PSigma.mk (PSigma.fst
    _v156_blockPosition) (PSigma.snd _v156_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns)) _v155_factorIndex))) (fun
    (_v157_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns))) => ((fun (_v158_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v2_inner
    _v3_columns)) => (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailInner _v2_inner))) (PSigma.mk (PSigma.fst
    _v154_tailRight) (PSigma.fst _v158_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailColumns _v3_columns))) (PSigma.mk (PSigma.snd
    _v154_tailRight) (PSigma.snd _v158_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns)) _v157_factorIndex)))
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailInner _v7_tailColumns)) _v153_rightIndex))))
    (_v146_inputCase))) (PSigma.fst (PSigma.snd (xmlSumElim% ((fun (_v159_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) => ((fun (_v160_tailLeft : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_tailRows _v6_tailInner))
    => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v131_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) _v132_currentProgram (fun (_v161_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) =>
    ((fun (_v162_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v1_rows _v2_inner)) =>
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v1_rows _v2_inner _v3_columns _v4_rank
    _v51_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v1_rows _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner))) (PSigma.mk (PSigma.fst
    _v162_blockPosition) (PSigma.snd _v162_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner)) _v161_factorIndex))) (fun
    (_v163_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v2_inner))) => ((fun (_v164_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v1_rows
    _v2_inner)) => (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows _v1_rows))) (PSigma.mk (PSigma.fst _v160_tailLeft)
    (PSigma.fst _v164_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailInner _v2_inner))) (PSigma.mk (PSigma.snd _v160_tailLeft) (PSigma.snd _v164_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner)) _v163_factorIndex)))
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows _v6_tailInner)) _v159_leftIndex)))) ((fun
    (_v165_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) => ((fun (_v166_tailRight : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailInner _v7_tailColumns)) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v131_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) _v132_currentProgram (fun (_v167_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)))
    => ((fun (_v168_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v2_inner _v3_columns)) =>
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v1_rows _v2_inner _v3_columns _v4_rank
    _v51_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v1_rows _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns))) (PSigma.mk (PSigma.fst
    _v168_blockPosition) (PSigma.snd _v168_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns)) _v167_factorIndex))) (fun
    (_v169_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns))) => ((fun (_v170_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v2_inner
    _v3_columns)) => (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailInner _v2_inner))) (PSigma.mk (PSigma.fst
    _v166_tailRight) (PSigma.fst _v170_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailColumns _v3_columns))) (PSigma.mk (PSigma.snd
    _v166_tailRight) (PSigma.snd _v170_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns)) _v169_factorIndex)))
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailInner _v7_tailColumns)) _v165_rightIndex))))
    (_v146_inputCase))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v131_currentCount _v132_currentProgram)
    (xmlSumElim% ((fun (_v171_leftWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))) ((fun (_v172_rightWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner
    _v7_tailColumns))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)))) (_v146_inputCase))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v130_lowerInput)) ((fun
    (_v134_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner))) => ((fun (_v135_tailLeft : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_tailRows
    _v6_tailInner)) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.linearFormCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v131_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) _v132_currentProgram (fun (_v136_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) =>
    ((fun (_v137_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v1_rows _v2_inner)) =>
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v1_rows _v2_inner _v3_columns _v4_rank
    _v51_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v1_rows _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner))) (PSigma.mk (PSigma.fst
    _v137_blockPosition) (PSigma.snd _v137_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner)) _v136_factorIndex))) (fun
    (_v138_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v2_inner))) => ((fun (_v139_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v1_rows
    _v2_inner)) => (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows _v1_rows))) (PSigma.mk (PSigma.fst _v135_tailLeft)
    (PSigma.fst _v139_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailInner _v2_inner))) (PSigma.mk (PSigma.snd _v135_tailLeft) (PSigma.snd _v139_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner)) _v138_factorIndex)))
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows _v6_tailInner)) _v134_leftIndex)))) ((fun
    (_v140_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) => ((fun (_v141_tailRight : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailInner _v7_tailColumns)) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.linearFormCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v131_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) _v132_currentProgram (fun (_v142_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)))
    => ((fun (_v143_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v2_inner _v3_columns)) =>
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v1_rows _v2_inner _v3_columns _v4_rank
    _v51_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v1_rows _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns))) (PSigma.mk (PSigma.fst
    _v143_blockPosition) (PSigma.snd _v143_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns)) _v142_factorIndex))) (fun
    (_v144_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns))) => ((fun (_v145_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v2_inner
    _v3_columns)) => (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailInner _v2_inner))) (PSigma.mk (PSigma.fst
    _v141_tailRight) (PSigma.fst _v145_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailColumns _v3_columns))) (PSigma.mk (PSigma.snd
    _v141_tailRight) (PSigma.snd _v145_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns)) _v144_factorIndex)))
    (_v133_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v52_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailInner _v7_tailColumns)) _v140_rightIndex)))))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v173_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v173_register) (fun (_v174_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v175_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v175_register) (fun (_v176_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v177_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v177_register) (fun (_v178_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) _v4_rank)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v4_rank (fun (_v179_termWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))))) (fun (_v180_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v181_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v181_register) (fun (_v182_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v183_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v183_register) (fun (_v184_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v4_rank (fun (_v185_termWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v186_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v186_register) (fun (_v187_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v188_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v188_register) (fun (_v189_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))))
    _v180_replacement))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) _v4_rank) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts.sumNatConstant
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v6_tailInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) _v4_rank)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v190_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v190_register) (fun (_v191_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v192_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v192_register) (fun (_v193_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))))))))) (fun
    (_v194_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v195_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v195_register) (fun (_v196_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v197_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v197_register) (fun (_v198_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) _v4_rank)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v194_replacement
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) _v4_rank)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_inputCost))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (PSigma.fst (PSigma.snd _v8_lowerProgram)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) _v4_rank)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) (initializeBlockInputsCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))

theorem layerCostArithmetic (_v1_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_leftArea :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_rightArea : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_tailLeftArea : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_tailRightArea :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_outputArea : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_previousCost : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea)
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank _v7_previousCost) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_rank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank _v7_previousCost) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))) (fun (_v8_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea) _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v8_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))) (fun
    (_v9_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea) _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v9_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))) (fun (_v10_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea) _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v10_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))) _v1_rank) (fun (_v11_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea) _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v11_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))) _v1_rank) (fun (_v12_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea) _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v12_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea))) _v1_rank) (fun
    (_v13_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea) _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v13_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea)) _v7_previousCost)
    _v1_rank) (fun (_v14_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea)
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v14_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v7_previousCost) _v1_rank) (fun (_v15_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea)
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v15_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) (fun (_v16_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea)
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v16_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) (fun (_v17_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea)
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v17_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) (fun (_v18_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea)
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) _v18_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea) _v4_tailLeftArea) (fun (_v19_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea) _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v19_replacement
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea) (fun (_v20_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea) _v5_tailRightArea)) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)) _v20_replacement) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea
    _v5_tailRightArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_rightArea _v5_tailRightArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) (fun (_v21_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v21_replacement _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) (fun (_v22_other :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_other
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v7_previousCost) _v1_rank) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) (fun (_v23_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v1_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v23_replacement _v1_rank))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v7_previousCost) (rdpc.MatrixMultiplicationExponent.FiniteData.add_right_swap
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea)) _v7_previousCost)
    _v1_rank) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) (fun (_v24_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) _v7_previousCost) _v1_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v24_replacement _v7_previousCost) _v1_rank))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea)) (fun
    (_v25_other : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v25_other (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_outputArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea))) _v1_rank) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea)) _v7_previousCost) (fun
    (_v26_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea)) _v7_previousCost)
    _v1_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v26_replacement _v1_rank))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea))
    _v7_previousCost))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_previousCost (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))) _v1_rank) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea) (fun
    (_v27_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea))) _v1_rank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v27_replacement)) _v1_rank))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) _v6_outputArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))) _v1_rank) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea
    _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) (fun (_v28_replacement
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))) _v1_rank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v28_replacement)) _v1_rank))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)) (fun
    (_v29_other : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v29_other (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))) _v1_rank))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add _v1_rank _v7_previousCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))) (fun (_v30_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank _v7_previousCost)
    _v30_replacement))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))) (fun (_v31_other :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v31_other
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftArea _v4_tailLeftArea))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v32_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rank _v7_previousCost)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v32_replacement (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_outputArea (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_leftArea _v4_tailLeftArea)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rightArea _v5_tailRightArea)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_rank)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v1_rank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))

theorem natMulInterchange (_v1_a : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_b :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_c : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_d :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d))
    = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c) _v2_b) _v4_d)
    (fun (_v5_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d))
    _v5_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b)) _v4_d)
    (fun (_v6_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d))
    _v6_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c)) _v4_d)
    (fun (_v7_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d))
    _v7_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) _v3_c) _v4_d)
    (fun (_v8_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d))
    _v8_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) _v3_c) _v4_d)
    (fun (_v9_other : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v9_other (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) _v3_c) _v4_d))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) _v3_c _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c)) _v4_d)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) _v3_c) (fun (_v10_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) _v3_c) _v4_d) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_replacement _v4_d))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_a
    _v2_b _v3_c))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b)) _v4_d) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c) (fun
    (_v11_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c)) _v4_d) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v11_replacement) _v4_d))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_b
    _v3_c))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c) _v2_b) _v4_d) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b)) (fun (_v12_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b)) _v4_d) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v12_replacement _v4_d))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c) _v2_b) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c) _v2_b) (fun (_v13_other :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_other
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c) _v2_b))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_a _v3_c _v2_b))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c) _v2_b _v4_d))

theorem natPowProduct (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_left _v3_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_right _v3_exponent)) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v2_right) _v3_exponent)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_left _v4_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_right _v4_bound)) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v2_right) _v4_bound))) rfl (fun (_v5_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v6_induction : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_left _v5_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_right _v5_previous)) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_left _v2_right) _v5_previous))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_left _v5_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_right _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v2_right)) (fun (_v7_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_left _v5_previous) _v1_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_right _v5_previous)
    _v2_right)) _v7_nextValue)) (natMulInterchange (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_left _v5_previous)
    _v1_left (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_right _v5_previous) _v2_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v2_right) _v5_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v2_right)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_left _v5_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_right _v5_previous)) (fun (_v8_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_left _v5_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_right _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_left _v2_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_replacement
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v2_right)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v2_right) _v5_previous) _v6_induction)))) _v3_exponent)

theorem powerMatrixProgramCost (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows
    _v5_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v5_exponent)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v5_exponent)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v5_exponent)))) = (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns
    _v2_inner _v4_rank _v5_exponent)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows
    _v6_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v6_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v6_bound)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v6_bound)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v6_bound)))) = (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns
    _v2_inner _v4_rank _v6_bound))) rfl (fun (_v7_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v8_induction : ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v7_previous)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v7_previous)))) = (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns
    _v2_inner _v4_rank _v7_previous))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) _v7_previous))))) (fun (_v9_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))))) _v9_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)))))) (fun (_v10_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))))) _v10_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous)))))) (fun (_v11_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))))) _v11_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)))))) (fun (_v12_nextValue
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))))) _v12_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous)))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns
    _v2_inner _v4_rank _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)))) _v4_rank) (fun (_v13_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))))) _v13_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous)))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v7_previous)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v7_previous))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)))) _v4_rank) (fun (_v14_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous))))) _v14_nextValue)) (extendMatrixProgramCost _v1_rows _v2_inner _v3_columns
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows
    _v2_inner _v3_columns _v4_rank _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)
    _v3_columns)))) _v4_rank) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v7_previous)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v7_previous)))) (fun (_v15_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v7_previous)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v1_rows _v2_inner _v3_columns
    _v4_rank _v7_previous))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)))) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)))) _v15_replacement)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)
    _v3_columns)))) _v4_rank))) rfl (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows
    _v3_columns _v2_inner _v4_rank _v7_previous) _v8_induction)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)))))) (layerCostArithmetic
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)
    _v3_columns)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner
    _v4_rank _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_rank (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)
    _v3_columns)) (fun (_v16_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_replacement (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)
    _v7_previous)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous))) (fun (_v17_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns
    _v7_previous) _v3_columns)) _v17_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)) (fun (_v18_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)
    _v3_columns)) _v18_nextValue)) (natMulInterchange (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    _v1_rows (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous) _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)
    _v7_previous)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous)) (fun (_v19_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v19_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)
    _v7_previous) (natPowProduct _v1_rows _v3_columns _v7_previous))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous)) (fun (_v20_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v20_replacement)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v7_previous) (natPowProduct _v1_rows _v2_inner _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) _v7_previous))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous)) (fun (_v21_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner
    _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) _v21_replacement)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) _v7_previous) (natPowProduct _v2_inner _v3_columns
    _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_columns _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_columns _v2_inner) _v7_previous))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) (fun (_v22_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) _v7_previous))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.powerCost _v1_rows _v3_columns _v2_inner _v4_rank
    _v7_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) _v7_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    _v7_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v22_replacement
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v22_replacement _v7_previous))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_columns _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_inner _v3_columns))))) _v5_exponent)

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramCosts

end
