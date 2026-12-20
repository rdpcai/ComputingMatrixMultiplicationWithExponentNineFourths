import rdpc.MatrixMultiplicationExponent.Application.Part1

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.Application

def evaluateCompiledMultiplicationUsing (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inner)
    _v3_rows)) (_v7_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_columns) _v4_inner)) (_v8_program :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v3_rows _v4_inner _v5_columns)) (_v18_runProgram : (∀
    (_v9_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)), (∀ (_v10_constantCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v11_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v12_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v13_constants :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v10_constantCount)), (∀ (_v14_inputs :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v11_inputCount)), (∀ (_v15_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v10_constantCount _v11_inputCount _v12_registerCount)),
    (PSigma (fun (_v16_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v12_registerCount)) => (PSigma (fun
    (_v17_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))))))))) : (PSigma (fun (_v19_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_columns)
    _v3_rows)) => (PSigma (fun (_v20_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))) :=
  ((fun (_v23_registerValues : (PSigma (fun (_v21_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program))) =>
    (PSigma (fun (_v22_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))) => (PSigma.mk (fun (_v24_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v25_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => ((PSigma.fst _v23_registerValues)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmOutput _v1_F _v3_rows _v4_inner _v5_columns _v8_program _v24_row
    _v25_column)))) (PSigma.snd _v23_registerValues))) (_v18_runProgram (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstantCount _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstants _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (fun
    (_v26_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v27_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v27_leftPosition) (PSigma.snd _v27_leftPosition)))) ((fun (_v28_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v28_rightPosition)
    (PSigma.snd _v28_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v26_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationProgram _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))))

def evaluateCompiledMultiplicationWithCounts (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field
    _v1_F)) (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inner)
    _v3_rows)) (_v7_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_columns) _v4_inner)) (_v8_program :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v3_rows _v4_inner _v5_columns)) : (PSigma (fun
    (_v9_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v5_columns) _v3_rows)) => (PSigma (fun (_v10_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))) :=
  (evaluateCompiledMultiplicationUsing _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right _v8_program
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F))

def multiplicationProgramOperationCounts (_v1_F : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_algorithm : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v2_rows _v3_inner _v4_columns)) :
    (PSigma (fun (_v6_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) :=
  ((fun (_v7_counts : (OperationCounts.OperationCountsWithin (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F
    _v2_rows _v3_inner _v4_columns _v5_algorithm))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingDifference (PSigma.fst (PSigma.snd _v7_counts))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm))
    (PSigma.fst (PSigma.snd _v7_counts)))) (OperationCounts.algorithmOperationCounts _v1_F _v2_rows _v3_inner _v4_columns
    _v5_algorithm))

theorem multiplicationProgramOperationCountsWithinCost (_v1_F : Type) (_v2_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_algorithm :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v2_rows _v3_inner _v4_columns)) : ((fun (_v7_forecast
    : (PSigma (fun (_v6_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat))) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst
    _v7_forecast) (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns
    _v5_algorithm)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.snd _v7_forecast)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm))))
    (multiplicationProgramOperationCounts _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm)) :=
  ((fun (_v8_counts : (OperationCounts.OperationCountsWithin (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F
    _v2_rows _v3_inner _v4_columns _v5_algorithm))) => (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd _v8_counts))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingDifference (PSigma.fst (PSigma.snd _v8_counts))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm))) (fun
    (_v9_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingDifference (PSigma.fst (PSigma.snd _v8_counts))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm))
    _v9_upper)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingDifference (PSigma.fst (PSigma.snd _v8_counts))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm))) (fun
    (_v10_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v10_lower (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd _v8_counts))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingDifference (PSigma.fst (PSigma.snd _v8_counts))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    (PSigma.snd _v8_counts)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingDifference (PSigma.fst
    (PSigma.snd _v8_counts)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns
    _v5_algorithm)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingDifference (PSigma.fst (PSigma.snd
    _v8_counts)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns
    _v5_algorithm)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (PSigma.fst (PSigma.snd _v8_counts)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingDifference (PSigma.fst (PSigma.snd _v8_counts))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingDifference (PSigma.fst (PSigma.snd _v8_counts))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.paddingDifference (PSigma.fst (PSigma.snd _v8_counts))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.padding_width (PSigma.fst (PSigma.snd _v8_counts))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm) (And.right
    (PSigma.snd (PSigma.snd _v8_counts))))) (And.right (PSigma.snd (PSigma.snd _v8_counts)))))
    (OperationCounts.algorithmOperationCounts _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm))

theorem gateCallCountsMatchInstructionCost (_v1_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputCount
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v1_constantCount _v2_inputCount _v3_registerCount)) :
    (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v1_constantCount _v2_inputCount _v3_registerCount
    _v4_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v1_constantCount _v2_inputCount
    _v3_registerCount _v4_gate))) = (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v1_constantCount
    _v2_inputCount _v3_registerCount _v4_gate)) ((PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts
    _v1_constantCount _v2_inputCount _v3_registerCount _v4_gate)) = (PSigma.fst (PSigma.snd (OperationCounts.gateOperationCounts
    _v1_constantCount _v2_inputCount _v3_registerCount _v4_gate))))) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.dttRec_Gate _v1_constantCount _v2_inputCount _v3_registerCount (fun
    (_v5_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v1_constantCount _v2_inputCount _v3_registerCount)) =>
    (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v1_constantCount _v2_inputCount _v3_registerCount
    _v5_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v1_constantCount _v2_inputCount
    _v3_registerCount _v5_gate))) = (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v1_constantCount
    _v2_inputCount _v3_registerCount _v5_gate)) ((PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts
    _v1_constantCount _v2_inputCount _v3_registerCount _v5_gate)) = (PSigma.fst (PSigma.snd (OperationCounts.gateOperationCounts
    _v1_constantCount _v2_inputCount _v3_registerCount _v5_gate)))))) (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_constantCount)) => (And.intro rfl rfl)) (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_inputCount)) => (And.intro rfl rfl)) (fun (_v8_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (fun (_v9_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (And.intro rfl rfl))) (fun (_v10_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (fun (_v11_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (And.intro rfl rfl))) (fun (_v12_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (fun (_v13_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (And.intro rfl rfl))) _v4_gate)

theorem programEvalCallCountsMatchInstructionCost (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_constantCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_constants :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constantCount)) (_v7_inputs :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inputCount)) (_v8_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constantCount _v4_inputCount _v5_registerCount)) :
    (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v5_registerCount _v6_constants _v7_inputs _v8_program))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v5_registerCount _v6_constants _v7_inputs _v8_program)))) = (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v3_constantCount _v4_inputCount _v5_registerCount _v8_program)) ((PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v5_registerCount _v6_constants _v7_inputs _v8_program))) = (PSigma.fst (PSigma.snd (OperationCounts.programOperationCounts
    _v3_constantCount _v4_inputCount _v5_registerCount _v8_program))))) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.rec _v3_constantCount _v4_inputCount (fun (_v9_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constantCount _v4_inputCount _v9_count)) => (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v9_count _v6_constants _v7_inputs _v10_program))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v9_count _v6_constants _v7_inputs _v10_program)))) = (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v3_constantCount _v4_inputCount _v9_count _v10_program)) ((PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v9_count _v6_constants _v7_inputs _v10_program))) = (PSigma.fst (PSigma.snd (OperationCounts.programOperationCounts
    _v3_constantCount _v4_inputCount _v9_count _v10_program)))))) (And.intro rfl rfl) (fun (_v11_previousCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previous :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constantCount _v4_inputCount _v11_previousCount)) =>
    (fun (_v13_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v3_constantCount _v4_inputCount
    _v11_previousCount)) => (fun (_v14_induction : (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) =
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v3_constantCount _v4_inputCount _v11_previousCount
    _v12_previous)) ((PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F
    _v2_ring _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous))) = (PSigma.fst
    (PSigma.snd (OperationCounts.programOperationCounts _v3_constantCount _v4_inputCount _v11_previousCount _v12_previous)))))) =>
    (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate)))) (fun (_v15_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)))) _v15_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate))) (fun (_v16_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)))) _v16_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F
    _v2_ring _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (fun (_v17_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)))) _v17_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F
    _v2_ring _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (fun (_v18_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v18_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F
    _v2_ring _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring
    _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring
    _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F
    _v2_ring _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F
    _v2_ring _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (fun (_v19_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F
    _v2_ring _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v19_endpoint (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring
    _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_right_swap (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)) (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring
    _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v7_inputs _v12_previous))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v3_constantCount _v4_inputCount _v11_previousCount
    _v12_previous) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v3_constantCount _v4_inputCount _v11_previousCount _v12_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts
    _v3_constantCount _v4_inputCount _v11_previousCount _v13_gate)))) (fun (_v20_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate)))) _v20_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (fun (_v21_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v21_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate)))))) rfl (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v3_constantCount
    _v4_inputCount _v11_previousCount _v12_previous) (And.left _v14_induction)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v3_constantCount _v4_inputCount _v11_previousCount
    _v12_previous) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate))) (fun (_v22_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v3_constantCount _v4_inputCount _v11_previousCount
    _v12_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v3_constantCount _v4_inputCount _v11_previousCount
    _v12_previous) _v22_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v3_constantCount
    _v4_inputCount _v11_previousCount _v13_gate) (And.left (gateCallCountsMatchInstructionCost _v3_constantCount _v4_inputCount
    _v11_previousCount _v13_gate))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (OperationCounts.programOperationCounts
    _v3_constantCount _v4_inputCount _v11_previousCount _v12_previous))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (fun (_v23_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) _v23_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (fun (_v24_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v11_previousCount _v6_constants _v7_inputs _v12_previous))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v24_endpoint (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))))) rfl (PSigma.fst (PSigma.snd (OperationCounts.programOperationCounts _v3_constantCount _v4_inputCount
    _v11_previousCount _v12_previous))) (And.right _v14_induction)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (OperationCounts.programOperationCounts _v3_constantCount _v4_inputCount _v11_previousCount _v12_previous)))
    (PSigma.fst (PSigma.snd (OperationCounts.gateOperationCounts _v3_constantCount _v4_inputCount _v11_previousCount _v13_gate))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate)) (fun (_v25_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (OperationCounts.programOperationCounts _v3_constantCount _v4_inputCount _v11_previousCount _v12_previous))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCallCounts _v3_constantCount _v4_inputCount _v11_previousCount
    _v13_gate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (OperationCounts.programOperationCounts
    _v3_constantCount _v4_inputCount _v11_previousCount _v12_previous))) _v25_endpoint))) rfl (PSigma.fst (PSigma.snd
    (OperationCounts.gateOperationCounts _v3_constantCount _v4_inputCount _v11_previousCount _v13_gate))) (And.right
    (gateCallCountsMatchInstructionCost _v3_constantCount _v4_inputCount _v11_previousCount _v13_gate))))))))) _v5_registerCount
    _v8_program)

theorem evaluateCompiledMultiplicationCountsExactly (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inner) _v3_rows)) (_v7_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_columns)
    _v4_inner)) (_v8_program : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v3_rows _v4_inner
    _v5_columns)) : (And ((PSigma.fst (PSigma.snd (evaluateCompiledMultiplicationWithCounts _v1_F _v2_field _v3_rows _v4_inner
    _v5_columns _v6_left _v7_right _v8_program))) = (PSigma.fst (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner
    _v5_columns _v8_program))) ((PSigma.snd (PSigma.snd (evaluateCompiledMultiplicationWithCounts _v1_F _v2_field _v3_rows
    _v4_inner _v5_columns _v6_left _v7_right _v8_program))) = (PSigma.snd (multiplicationProgramOperationCounts _v1_F _v3_rows
    _v4_inner _v5_columns _v8_program)))) :=
  (And.intro (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.dualAddRightCancel (PSigma.fst (PSigma.snd
    (evaluateCompiledMultiplicationWithCounts _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right _v8_program)))
    (PSigma.fst (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (PSigma.snd
    (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v3_rows
    _v4_inner _v5_columns _v8_program) (fun (_v9_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (evaluateCompiledMultiplicationWithCounts _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right _v8_program)))
    (PSigma.snd (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program))) _v9_endpoint))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (evaluateCompiledMultiplicationWithCounts _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right
    _v8_program))) (PSigma.snd (PSigma.snd (evaluateCompiledMultiplicationWithCounts _v1_F _v2_field _v3_rows _v4_inner
    _v5_columns _v6_left _v7_right _v8_program)))) (fun (_v10_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (evaluateCompiledMultiplicationWithCounts _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right _v8_program)))
    (PSigma.snd (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program))) _v10_endpoint))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.snd (multiplicationProgramOperationCounts _v1_F _v3_rows
    _v4_inner _v5_columns _v8_program)) (fun (_v11_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (evaluateCompiledMultiplicationWithCounts _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right _v8_program)))
    (PSigma.snd (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (evaluateCompiledMultiplicationWithCounts _v1_F
    _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right _v8_program))) _v11_endpoint))) rfl (PSigma.snd (PSigma.snd
    (evaluateCompiledMultiplicationWithCounts _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right _v8_program)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.snd (PSigma.snd (evaluateCompiledMultiplicationWithCounts
    _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right _v8_program))) (fun (_v12_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v12_endpoint
    (PSigma.snd (PSigma.snd (evaluateCompiledMultiplicationWithCounts _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left
    _v7_right _v8_program))))) rfl (PSigma.snd (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns
    _v8_program)) (And.right (programEvalCallCountsMatchInstructionCost _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstantCount _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstants _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (fun
    (_v13_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v14_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v14_leftPosition) (PSigma.snd _v14_leftPosition)))) ((fun (_v15_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v15_rightPosition)
    (PSigma.snd _v15_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v13_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationProgram _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v3_rows _v4_inner _v5_columns _v8_program) (And.left
    (programEvalCallCountsMatchInstructionCost _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstantCount _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstants _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (fun
    (_v16_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v17_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v17_leftPosition) (PSigma.snd _v17_leftPosition)))) ((fun (_v18_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v18_rightPosition)
    (PSigma.snd _v18_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v16_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationProgram _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner
    _v5_columns _v8_program)) (PSigma.snd (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns
    _v8_program))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (PSigma.snd
    (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program))) (fun (_v19_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v19_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner
    _v5_columns _v8_program)) (PSigma.snd (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns
    _v8_program))))) rfl (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v3_rows _v4_inner _v5_columns
    _v8_program) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.snd (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (PSigma.fst
    (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program))) (fun (_v20_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner
    _v5_columns _v8_program)) (PSigma.snd (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns
    _v8_program))) _v20_endpoint)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (PSigma.fst
    (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (PSigma.snd
    (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding.padding_width (PSigma.snd
    (multiplicationProgramOperationCounts _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v3_rows _v4_inner _v5_columns _v8_program) (And.right
    (multiplicationProgramOperationCountsWithinCost _v1_F _v3_rows _v4_inner _v5_columns _v8_program))))))) (And.right
    (programEvalCallCountsMatchInstructionCost _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstantCount _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstants _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (fun
    (_v21_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v22_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v22_leftPosition) (PSigma.snd _v22_leftPosition)))) ((fun (_v23_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v23_rightPosition)
    (PSigma.snd _v23_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v21_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationProgram _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program)))))

end rdpc.MatrixMultiplicationExponent.Application

end
