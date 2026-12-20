import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts

theorem sumNatCongr (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_length)) (_v3_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_length)) (_v5_agree :
    ((∀ (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)), ((_v2_left _v4_index) = (_v3_right
    _v4_index))) : Prop)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_length _v2_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_length _v3_right)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v7_currentLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v6_bound)), ((∀ (_v8_currentRight : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_bound)), ((∀ (_v10_currentAgreement : ((∀ (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_bound)), ((_v7_currentLeft _v9_index) = (_v8_currentRight _v9_index))) :
    Prop)), ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_bound _v7_currentLeft) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_bound _v8_currentRight))) : Prop)) : Prop)) : Prop)) (fun
    (_v11_currentLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_currentRight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v14_currentAgreement : ((∀ (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v11_currentLeft
    _v13_index) = (_v12_currentRight _v13_index))) : Prop)) => rfl))) (fun (_v15_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v20_induction : ((∀ (_v16_currentLeft :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_previous)), ((∀
    (_v17_currentRight : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v15_previous)), ((∀ (_v19_currentAgreement : ((∀ (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v15_previous)), ((_v16_currentLeft _v18_index) = (_v17_currentRight _v18_index))) : Prop)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous _v16_currentLeft) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous _v17_currentRight))) : Prop)) : Prop)) : Prop)) => (fun
    (_v21_currentLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))) => (fun (_v22_currentRight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))) => (fun (_v24_currentAgreement : ((∀ (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))),
    ((_v21_currentLeft _v23_index) = (_v22_currentRight _v23_index))) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_currentRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v25_index)))) (_v21_currentLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) (fun (_v26_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun
    (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_currentLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v27_index)))) (_v21_currentLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) _v26_nextValue)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun
    (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_currentLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v28_index)))) (fun (_v29_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun
    (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_currentLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v30_index)))) (_v21_currentLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v29_replacement (_v21_currentLeft (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_currentRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v31_index)))) (_v20_induction (fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_currentLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v32_index))) (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_currentRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v33_index))) (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v24_currentAgreement
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v34_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun
    (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_currentRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v35_index)))) (_v22_currentRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v21_currentLeft (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previous)) (fun (_v36_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_currentRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v37_index)))) (_v21_currentLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previous (fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_currentRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v38_index)))) _v36_replacement))) rfl
    (_v22_currentRight (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous)) (_v24_currentAgreement
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))))))))) _v1_length) _v2_left _v3_right _v5_agree)

theorem sumNatConstant (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_value :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_length (fun
    (_v3_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) => _v2_value)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_value _v1_length)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v4_bound (fun (_v5_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_bound)) => _v2_value)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_value _v4_bound))) rfl (fun (_v6_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_induction :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_previous (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_previous)) => _v2_value)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_value _v6_previous))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_previous (fun
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_previous)) => _v2_value)) (fun (_v10_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_previous (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_previous)) => _v2_value)) _v2_value) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_replacement _v2_value))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_value _v6_previous) _v8_induction))) _v1_length)

abbrev GeneratorCost (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_size
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_generator :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator _v1_constants _v2_inputs _v3_hostCount
    _v4_size)) (_v6_weight : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v4_size)) : Prop :=
  ((∀ (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)), ((∀ (_v8_currentCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v9_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v8_currentCount)), ((∀
    (_v10_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v8_currentCount) _v3_hostCount)), ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs
    (PSigma.fst (_v5_generator _v7_index _v8_currentCount _v9_program _v10_embedding)) (PSigma.fst (PSigma.snd (_v5_generator
    _v7_index _v8_currentCount _v9_program _v10_embedding)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v8_currentCount _v9_program)
    (_v6_weight _v7_index)))) : Prop)) : Prop)) : Prop)) : Prop)

theorem collectRegistersCost (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_size
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_host :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v3_hostCount)) (_v6_generator
    : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator _v1_constants _v2_inputs
    _v3_hostCount _v4_size)) (_v7_weight : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_size)) (_v8_generatorCost : (GeneratorCost _v1_constants _v2_inputs
    _v3_hostCount _v4_size _v6_generator _v7_weight)) : ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    _v1_constants _v2_inputs _v3_hostCount _v4_size _v5_host _v6_generator)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v4_size _v5_host _v6_generator)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v4_size _v7_weight))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v10_currentGenerator : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator
    _v1_constants _v2_inputs _v3_hostCount _v9_bound)), ((∀ (_v11_currentWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_bound)), ((∀
    (_v12_currentLaw : (GeneratorCost _v1_constants _v2_inputs _v3_hostCount _v9_bound _v10_currentGenerator _v11_currentWeight)),
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v9_bound _v5_host _v10_currentGenerator)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v9_bound _v5_host _v10_currentGenerator)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v9_bound _v11_currentWeight)))) : Prop)) : Prop)) : Prop)) (fun
    (_v13_currentGenerator : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator _v1_constants
    _v2_inputs _v3_hostCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v14_currentWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v15_currentLaw : (GeneratorCost _v1_constants _v2_inputs
    _v3_hostCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_currentGenerator _v14_currentWeight)) => rfl))) (fun
    (_v16_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v20_induction : ((∀ (_v17_currentGenerator :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator _v1_constants _v2_inputs _v3_hostCount
    _v16_previous)), ((∀ (_v18_currentWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_previous)), ((∀ (_v19_currentLaw : (GeneratorCost _v1_constants
    _v2_inputs _v3_hostCount _v16_previous _v17_currentGenerator _v18_currentWeight)),
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v16_previous _v5_host _v17_currentGenerator)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v16_previous _v5_host _v17_currentGenerator)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v16_previous _v18_currentWeight)))) : Prop)) : Prop)) : Prop)) => (fun
    (_v21_currentGenerator : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator _v1_constants
    _v2_inputs _v3_hostCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))) => (fun (_v22_currentWeight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))) => (fun (_v23_currentLaw : (GeneratorCost
    _v1_constants _v2_inputs _v3_hostCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous)
    _v21_currentGenerator _v22_currentWeight)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v16_previous (fun (_v24_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v24_tailIndex))))) (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous))) (fun (_v25_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst (_v21_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v16_previous _v5_host (fun (_v26_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) =>
    (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v26_tailIndex))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs
    _v3_hostCount _v16_previous _v5_host (fun (_v27_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous))
    => (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v27_tailIndex))))))
    (PSigma.fst (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    _v1_constants _v2_inputs _v3_hostCount _v16_previous _v5_host (fun (_v28_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v21_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v28_tailIndex))))))))) (PSigma.fst (PSigma.snd
    (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v16_previous _v5_host (fun (_v29_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) =>
    (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v29_tailIndex))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs
    _v3_hostCount _v16_previous _v5_host (fun (_v30_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous))
    => (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v30_tailIndex))))))
    (PSigma.fst (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    _v1_constants _v2_inputs _v3_hostCount _v16_previous _v5_host (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v21_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v31_tailIndex))))))))))) _v25_nextValue)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v16_previous _v5_host (fun (_v32_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) =>
    (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v32_tailIndex))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs
    _v3_hostCount _v16_previous _v5_host (fun (_v33_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous))
    => (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v33_tailIndex)))))))
    (_v22_currentWeight (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous))) (fun (_v34_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst (_v21_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v16_previous _v5_host (fun (_v35_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) =>
    (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v35_tailIndex))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs
    _v3_hostCount _v16_previous _v5_host (fun (_v36_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous))
    => (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v36_tailIndex))))))
    (PSigma.fst (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    _v1_constants _v2_inputs _v3_hostCount _v16_previous _v5_host (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v21_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v37_tailIndex))))))))) (PSigma.fst (PSigma.snd
    (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v16_previous _v5_host (fun (_v38_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) =>
    (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v38_tailIndex))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs
    _v3_hostCount _v16_previous _v5_host (fun (_v39_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous))
    => (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v39_tailIndex))))))
    (PSigma.fst (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    _v1_constants _v2_inputs _v3_hostCount _v16_previous _v5_host (fun (_v40_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v21_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v40_tailIndex))))))))))) _v34_nextValue))
    (_v23_currentLaw (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v16_previous _v5_host (fun (_v41_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) =>
    (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v41_tailIndex))))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs
    _v3_hostCount _v16_previous _v5_host (fun (_v42_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous))
    => (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v42_tailIndex))))))
    (PSigma.fst (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    _v1_constants _v2_inputs _v3_hostCount _v16_previous _v5_host (fun (_v43_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v21_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v43_tailIndex))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v16_previous (fun (_v44_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v44_tailIndex))))) (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    _v1_constants _v2_inputs _v3_hostCount _v16_previous _v5_host (fun (_v45_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v21_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v45_tailIndex))))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v16_previous _v5_host (fun (_v46_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) =>
    (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v46_tailIndex))))))) (fun
    (_v47_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    _v1_constants _v2_inputs _v3_hostCount _v16_previous _v5_host (fun (_v48_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v21_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v48_tailIndex))))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs _v3_hostCount
    _v16_previous _v5_host (fun (_v49_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) =>
    (_v21_currentGenerator (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v49_tailIndex)))))))
    (_v22_currentWeight (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v47_replacement (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs _v3_hostCount _v5_host) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v16_previous (fun
    (_v50_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v50_tailIndex))))) (_v20_induction (fun (_v51_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v21_currentGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v51_tailIndex))) (fun (_v52_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v52_tailIndex))) (fun (_v53_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (fun (_v54_currentCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v55_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v54_currentCount)) => (fun
    (_v56_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v54_currentCount) _v3_hostCount)) => (_v23_currentLaw (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous
    _v53_tailIndex) _v54_currentCount _v55_program _v56_embedding)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v16_previous (fun
    (_v57_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v57_tailIndex)))) (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs _v3_hostCount _v5_host) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v16_previous (fun
    (_v58_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v58_tailIndex)))) (_v22_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous))))))))) _v4_size) _v6_generator _v7_weight
    _v8_generatorCost)

theorem foldIndicesCost (_v1_State : Type) (_v2_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_measure : (∀
    (_v3_state : _v1_State), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) (_v7_step : (∀ (_v5_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_size)), (∀ (_v6_state : _v1_State), _v1_State))) (_v8_weight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_size)) (_v11_costLaw
    : ((∀ (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_size)), ((∀ (_v10_state : _v1_State), ((_v4_measure
    (_v7_step _v9_index _v10_state)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure _v10_state) (_v8_weight
    _v9_index)))) : Prop)) : Prop)) (_v12_initial : _v1_State) : ((_v4_measure
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices _v1_State _v2_size _v7_step _v12_initial)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure _v12_initial)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_size _v8_weight))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v13_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v16_currentStep : (∀ (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_bound)), (∀ (_v15_state :
    _v1_State), _v1_State))), ((∀ (_v17_currentWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_bound)), ((∀ (_v20_currentLaw : ((∀ (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_bound)), ((∀ (_v19_state : _v1_State), ((_v4_measure (_v16_currentStep
    _v18_index _v19_state)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure _v19_state) (_v17_currentWeight
    _v18_index)))) : Prop)) : Prop)), ((∀ (_v21_currentInitial : _v1_State), ((_v4_measure
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices _v1_State _v13_bound _v16_currentStep
    _v21_currentInitial)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure _v21_currentInitial)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_bound _v17_currentWeight)))) : Prop)) : Prop)) : Prop)) : Prop))
    (fun (_v24_currentStep : (∀ (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (∀ (_v23_state : _v1_State), _v1_State))) => (fun (_v25_currentWeight
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v28_currentLaw : ((∀ (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((∀ (_v27_state :
    _v1_State), ((_v4_measure (_v24_currentStep _v26_index _v27_state)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v4_measure _v27_state) (_v25_currentWeight _v26_index)))) : Prop)) : Prop)) => (fun (_v29_currentInitial : _v1_State) =>
    rfl)))) (fun (_v30_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v39_induction : ((∀
    (_v33_currentStep : (∀ (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)), (∀ (_v32_state :
    _v1_State), _v1_State))), ((∀ (_v34_currentWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v30_previous)), ((∀ (_v37_currentLaw : ((∀ (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)), ((∀ (_v36_state : _v1_State), ((_v4_measure
    (_v33_currentStep _v35_index _v36_state)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure _v36_state)
    (_v34_currentWeight _v35_index)))) : Prop)) : Prop)), ((∀ (_v38_currentInitial : _v1_State), ((_v4_measure
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices _v1_State _v30_previous _v33_currentStep
    _v38_currentInitial)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure _v38_currentInitial)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v30_previous _v34_currentWeight)))) : Prop)) : Prop)) : Prop)) : Prop))
    => (fun (_v42_currentStep : (∀ (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_previous))), (∀ (_v41_state : _v1_State), _v1_State))) => (fun
    (_v43_currentWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_previous))) => (fun (_v46_currentLaw : ((∀ (_v44_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_previous))), ((∀
    (_v45_state : _v1_State), ((_v4_measure (_v42_currentStep _v44_index _v45_state)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure _v45_state) (_v43_currentWeight _v44_index)))) : Prop)) :
    Prop)) => (fun (_v47_currentInitial : _v1_State) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure
    _v47_currentInitial) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v30_previous (fun (_v48_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v48_tailIndex))))) (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_previous))) (fun (_v49_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v4_measure
    (_v42_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_previous)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices _v1_State _v30_previous (fun (_v50_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v42_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v50_tailIndex))) _v47_currentInitial)))
    _v49_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v4_measure (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices _v1_State _v30_previous (fun
    (_v51_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v42_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v51_tailIndex))) _v47_currentInitial))
    (_v43_currentWeight (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_previous))) (fun (_v52_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v4_measure
    (_v42_currentStep (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_previous)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices _v1_State _v30_previous (fun (_v53_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v42_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v53_tailIndex))) _v47_currentInitial)))
    _v52_nextValue)) (_v46_currentLaw (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_previous)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices _v1_State _v30_previous (fun (_v54_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v42_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v54_tailIndex))) _v47_currentInitial))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure
    _v47_currentInitial) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v30_previous (fun (_v55_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v55_tailIndex))))) (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_previous))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v4_measure
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices _v1_State _v30_previous (fun (_v56_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v42_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v56_tailIndex))) _v47_currentInitial)) (fun
    (_v57_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices _v1_State _v30_previous (fun (_v58_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v42_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v58_tailIndex))) _v47_currentInitial))
    (_v43_currentWeight (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v57_replacement (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_previous))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure _v47_currentInitial)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v30_previous (fun (_v59_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v59_tailIndex))))) (_v39_induction (fun (_v60_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v42_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v60_tailIndex))) (fun (_v61_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v61_tailIndex))) (fun (_v62_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (fun (_v63_oldState : _v1_State) => (_v46_currentLaw
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v62_tailIndex) _v63_oldState))) _v47_currentInitial)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_measure _v47_currentInitial)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v30_previous (fun
    (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v64_tailIndex)))) (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (_v4_measure _v47_currentInitial)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v30_previous (fun (_v65_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_previous)) => (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v30_previous _v65_tailIndex)))) (_v43_currentWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v30_previous)))))))))) _v2_size) _v7_step _v8_weight _v11_costLaw
    _v12_initial)

theorem weightedAddCost (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_host
    : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v3_hostCount))
    (_v5_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) (_v6_operand :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) (_v7_accumulator :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) :
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v1_constants _v2_inputs _v3_hostCount
    _v4_host _v5_coefficient _v6_operand _v7_accumulator)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v1_constants _v2_inputs _v3_hostCount
    _v4_host _v5_coefficient _v6_operand _v7_accumulator)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v4_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) :=
  rfl

theorem linearFormCost (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_terms : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_host :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v3_hostCount))
    (_v6_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_hostCount) _v4_terms)) (_v7_operands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v4_terms)) (_v8_zeroRegister :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) :
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v4_terms _v5_host _v6_coefficients _v7_operands _v8_zeroRegister)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v4_terms _v5_host _v6_coefficients _v7_operands _v8_zeroRegister)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_terms))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v10_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v9_bound)), ((∀ (_v11_operands :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    _v9_bound)), ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v9_bound _v5_host _v10_coefficients _v11_operands _v8_zeroRegister)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v9_bound _v5_host _v10_coefficients _v11_operands _v8_zeroRegister)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_bound)))) :
    Prop)) : Prop)) (fun (_v12_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (fun (_v13_operands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_hostCount) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl)) (fun (_v14_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v17_induction : ((∀ (_v15_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    _v14_previous)), ((∀ (_v16_operands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v14_previous)),
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host _v15_coefficients _v16_operands _v8_zeroRegister)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host _v15_coefficients _v16_operands _v8_zeroRegister)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs _v3_hostCount _v5_host) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_previous)))) : Prop)) : Prop)) => (fun (_v18_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previous))) => (fun (_v19_operands :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previous))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs _v3_hostCount _v5_host) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v20_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host (fun (_v21_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v21_tailIndex))) (fun
    (_v22_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v22_tailIndex))) _v8_zeroRegister)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v23_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v23_tailIndex))) (fun
    (_v24_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v24_tailIndex))) _v8_zeroRegister))) ((PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants
    _v2_inputs _v3_hostCount _v14_previous _v5_host (fun (_v25_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v14_previous)) => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v25_tailIndex)))
    (fun (_v26_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v26_tailIndex))) _v8_zeroRegister))))
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v27_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v27_tailIndex))) (fun
    (_v28_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v28_tailIndex))) _v8_zeroRegister)))) (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host (fun (_v29_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v29_tailIndex))) (fun
    (_v30_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v30_tailIndex))) _v8_zeroRegister))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v1_constants _v2_inputs
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v31_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v31_tailIndex))) (fun
    (_v32_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v32_tailIndex))) _v8_zeroRegister)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v33_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v33_tailIndex))) (fun
    (_v34_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v34_tailIndex))) _v8_zeroRegister))) ((PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants
    _v2_inputs _v3_hostCount _v14_previous _v5_host (fun (_v35_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v14_previous)) => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v35_tailIndex)))
    (fun (_v36_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v36_tailIndex))) _v8_zeroRegister))))
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v37_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v37_tailIndex))) (fun
    (_v38_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v38_tailIndex))) _v8_zeroRegister)))) (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host (fun (_v39_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v39_tailIndex))) (fun
    (_v40_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v40_tailIndex))) _v8_zeroRegister))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v20_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host (fun (_v41_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v41_tailIndex))) (fun
    (_v42_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v42_tailIndex))) _v8_zeroRegister)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v43_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v43_tailIndex))) (fun
    (_v44_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v44_tailIndex))) _v8_zeroRegister))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v45_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host (fun (_v46_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v46_tailIndex))) (fun
    (_v47_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v47_tailIndex))) _v8_zeroRegister)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v48_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v48_tailIndex))) (fun
    (_v49_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v49_tailIndex))) _v8_zeroRegister))) ((PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants
    _v2_inputs _v3_hostCount _v14_previous _v5_host (fun (_v50_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v14_previous)) => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v50_tailIndex)))
    (fun (_v51_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v51_tailIndex))) _v8_zeroRegister))))
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v52_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v52_tailIndex))) (fun
    (_v53_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v53_tailIndex))) _v8_zeroRegister)))) (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host (fun (_v54_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v54_tailIndex))) (fun
    (_v55_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v55_tailIndex))) _v8_zeroRegister))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd _v1_constants _v2_inputs
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v56_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v56_tailIndex))) (fun
    (_v57_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v57_tailIndex))) _v8_zeroRegister)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v58_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v58_tailIndex))) (fun
    (_v59_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v59_tailIndex))) _v8_zeroRegister))) ((PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants
    _v2_inputs _v3_hostCount _v14_previous _v5_host (fun (_v60_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v14_previous)) => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v60_tailIndex)))
    (fun (_v61_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v61_tailIndex))) _v8_zeroRegister))))
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v62_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v62_tailIndex))) (fun
    (_v63_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v63_tailIndex))) _v8_zeroRegister)))) (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host (fun (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v64_tailIndex))) (fun
    (_v65_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v65_tailIndex))) _v8_zeroRegister))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v45_nextValue)) (weightedAddCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host (fun (_v66_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v66_tailIndex))) (fun
    (_v67_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v67_tailIndex))) _v8_zeroRegister)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v68_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v68_tailIndex))) (fun
    (_v69_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v69_tailIndex))) _v8_zeroRegister))) ((PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants
    _v2_inputs _v3_hostCount _v14_previous _v5_host (fun (_v70_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v14_previous)) => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v70_tailIndex)))
    (fun (_v71_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v71_tailIndex))) _v8_zeroRegister))))
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v72_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v72_tailIndex))) (fun
    (_v73_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v73_tailIndex))) _v8_zeroRegister)))) (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host (fun (_v74_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v74_tailIndex))) (fun
    (_v75_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v75_tailIndex))) _v8_zeroRegister))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs _v3_hostCount
    _v14_previous _v5_host (fun (_v76_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v76_tailIndex))) (fun
    (_v77_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v77_tailIndex))) _v8_zeroRegister)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v78_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v78_tailIndex))) (fun
    (_v79_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v79_tailIndex))) _v8_zeroRegister)))) (fun
    (_v80_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    _v1_constants _v2_inputs _v3_hostCount _v14_previous _v5_host (fun (_v81_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v18_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v81_tailIndex))) (fun (_v82_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v82_tailIndex))) _v8_zeroRegister)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm _v1_constants _v2_inputs
    _v3_hostCount _v14_previous _v5_host (fun (_v83_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous))
    => (_v18_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v83_tailIndex))) (fun
    (_v84_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v84_tailIndex))) _v8_zeroRegister))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v80_replacement
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_previous))
    (_v17_induction (fun (_v85_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v18_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v85_tailIndex))) (fun (_v86_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v19_operands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v86_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs _v3_hostCount _v5_host) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v5_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v4_terms) _v6_coefficients _v7_operands)

theorem spliceGateCost (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_templateConstants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_templateInputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_templateCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_constantMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_hostCount) _v4_templateConstants)) (_v8_inputMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v5_templateInputs)) (_v9_frame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v1_constants _v2_inputs _v3_hostCount
    _v6_templateCount)) (_v10_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v4_templateConstants
    _v5_templateInputs _v6_templateCount)) : ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants
    _v2_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v1_constants
    _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs _v6_templateCount _v7_constantMap _v8_inputMap _v9_frame
    _v10_gate)) (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate
    _v1_constants _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs _v6_templateCount _v7_constantMap _v8_inputMap
    _v9_frame _v10_gate)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst _v9_frame) (PSigma.fst
    (PSigma.snd _v9_frame))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v4_templateConstants
    _v5_templateInputs _v6_templateCount _v10_gate))) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.dttRec_Gate _v4_templateConstants _v5_templateInputs _v6_templateCount
    (fun (_v11_case : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v4_templateConstants _v5_templateInputs
    _v6_templateCount)) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v6_templateCount _v7_constantMap _v8_inputMap _v9_frame _v11_case)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v1_constants _v2_inputs
    _v3_hostCount _v4_templateConstants _v5_templateInputs _v6_templateCount _v7_constantMap _v8_inputMap _v9_frame _v11_case))))
    = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs (PSigma.fst _v9_frame) (PSigma.fst (PSigma.snd _v9_frame)))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v4_templateConstants _v5_templateInputs _v6_templateCount
    _v11_case)))) (fun (_v12_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_templateConstants)) => rfl) (fun
    (_v13_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_templateInputs)) => rfl) (fun (_v14_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) => (fun (_v15_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) => rfl)) (fun (_v16_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) => (fun (_v17_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) => rfl)) (fun (_v18_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) => (fun (_v19_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) => rfl)) _v10_gate)

theorem spliceProgramCost (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_templateConstants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_templateInputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_templateCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_constantMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_hostCount) _v4_templateConstants)) (_v8_inputMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v5_templateInputs)) (_v9_host :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v3_hostCount)) (_v10_template
    : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v4_templateConstants _v5_templateInputs
    _v6_templateCount)) : ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v6_templateCount _v7_constantMap _v8_inputMap _v9_host _v10_template)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs
    _v3_hostCount _v4_templateConstants _v5_templateInputs _v6_templateCount _v7_constantMap _v8_inputMap _v9_host
    _v10_template)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v9_host)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v4_templateConstants _v5_templateInputs _v6_templateCount
    _v10_template))) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.rec _v4_templateConstants _v5_templateInputs (fun
    (_v11_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_case :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v4_templateConstants _v5_templateInputs _v11_bound)) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v11_bound _v7_constantMap _v8_inputMap _v9_host _v12_case)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v11_bound _v7_constantMap _v8_inputMap _v9_host _v12_case)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs _v3_hostCount _v9_host) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v4_templateConstants _v5_templateInputs _v11_bound _v12_case)))) rfl (fun (_v13_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_prefix :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v4_templateConstants _v5_templateInputs _v13_previous))
    => (fun (_v15_lastGate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v4_templateConstants _v5_templateInputs
    _v13_previous)) => (fun (_v16_induction : ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants
    _v2_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants
    _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host
    _v14_prefix)) (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    _v1_constants _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap
    _v9_host _v14_prefix)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v9_host)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v4_templateConstants _v5_templateInputs _v13_previous
    _v14_prefix)))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v9_host)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v4_templateConstants _v5_templateInputs _v13_previous
    _v14_prefix)) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v4_templateConstants _v5_templateInputs
    _v13_previous _v15_lastGate)) (fun (_v17_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate
    _v1_constants _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host _v14_prefix) _v15_lastGate))
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v1_constants
    _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host _v14_prefix) _v15_lastGate))))
    _v17_nextValue)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host _v14_prefix)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs
    _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host _v14_prefix))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v4_templateConstants _v5_templateInputs _v13_previous
    _v15_lastGate)) (fun (_v18_nextValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs (PSigma.fst (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate
    _v1_constants _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host _v14_prefix) _v15_lastGate))
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceGate _v1_constants
    _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host _v14_prefix) _v15_lastGate))))
    _v18_nextValue)) (spliceGateCost _v1_constants _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous
    _v7_constantMap _v8_inputMap (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants
    _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host
    _v14_prefix) _v15_lastGate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constants _v2_inputs _v3_hostCount _v9_host) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v4_templateConstants _v5_templateInputs _v13_previous _v14_prefix))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v4_templateConstants _v5_templateInputs _v13_previous
    _v15_lastGate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host _v14_prefix)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs
    _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host _v14_prefix))))
    (fun (_v19_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs _v3_hostCount
    _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host _v14_prefix)) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram _v1_constants _v2_inputs
    _v3_hostCount _v4_templateConstants _v5_templateInputs _v13_previous _v7_constantMap _v8_inputMap _v9_host _v14_prefix))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v4_templateConstants _v5_templateInputs _v13_previous
    _v15_lastGate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v19_replacement
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v4_templateConstants _v5_templateInputs _v13_previous
    _v15_lastGate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v9_host)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v4_templateConstants _v5_templateInputs _v13_previous
    _v14_prefix)) _v16_induction)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v9_host)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v4_templateConstants _v5_templateInputs _v13_previous _v14_prefix)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v4_templateConstants _v5_templateInputs _v13_previous
    _v15_lastGate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constants _v2_inputs _v3_hostCount _v9_host)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v4_templateConstants _v5_templateInputs _v13_previous
    _v14_prefix) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v4_templateConstants _v5_templateInputs
    _v13_previous _v15_lastGate))))))) _v6_templateCount _v10_template)

theorem sumNatSplit (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_left)) (_v4_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_right)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v2_right)
    (fun (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left
    _v2_right))) => (xmlSumElim% (_v3_leftValues) (_v4_rightValues) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    _v1_left _v2_right _v5_index))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_left _v3_leftValues)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_right _v4_rightValues))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v7_currentRightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_bound)), ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v6_bound) (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v6_bound))) =>
    (xmlSumElim% (_v3_leftValues) (_v7_currentRightValues) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left
    _v6_bound _v8_index))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_left _v3_leftValues)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_bound _v7_currentRightValues)))) : Prop)) (fun
    (_v9_currentRightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl) (fun (_v10_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_induction : ((∀ (_v11_currentRightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_previous)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left
    _v10_previous) (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous))) => (xmlSumElim% (_v3_leftValues)
    (_v11_currentRightValues) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left _v10_previous _v12_index))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_left
    _v3_leftValues) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v10_previous _v11_currentRightValues)))) : Prop)) =>
    (fun (_v14_currentRightValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previous))) =>
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_left
    _v3_leftValues) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v10_previous (fun (_v15_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v15_tailIndex))))) (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))) (fun (_v16_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)))
    => (xmlSumElim% (_v3_leftValues) (_v14_currentRightValues) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) _v17_index)))))) (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))) _v16_nextValue)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)
    (fun (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_left _v10_previous))) => (xmlSumElim% (_v3_leftValues) ((fun (_v19_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v19_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left _v10_previous _v18_index))))) (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))) (fun (_v20_nextValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)))
    => (xmlSumElim% (_v3_leftValues) (_v14_currentRightValues) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) _v21_index)))))) (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))) _v20_nextValue)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)))
    => (xmlSumElim% (_v3_leftValues) (_v14_currentRightValues) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) _v22_index)))))) (fun (_v23_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) (fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)))
    => (xmlSumElim% (_v3_leftValues) (_v14_currentRightValues) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) _v24_index)))))) (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v23_replacement (_v14_currentRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)
    (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_left _v10_previous))) => (xmlSumElim% (_v3_leftValues) ((fun (_v26_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v26_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left _v10_previous _v25_index))))) (sumNatCongr
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)))
    => (xmlSumElim% (_v3_leftValues) (_v14_currentRightValues) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) _v27_index))))) (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)))
    => (xmlSumElim% (_v3_leftValues) ((fun (_v29_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) =>
    (_v14_currentRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v29_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left _v10_previous _v28_index)))) (fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)))
    => (xmlSumRec% ((fun (_v33_split : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_left))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)))) => ((xmlSumElim% (_v3_leftValues)
    (_v14_currentRightValues) ((xmlSumElim% ((fun (_v34_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_left))
    => (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_left))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previous)))
    (_v34_leftIndex)))) ((fun (_v35_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_left)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previous)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v35_rightIndex))))) (_v33_split)))) = (xmlSumElim%
    (_v3_leftValues) ((fun (_v36_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) =>
    (_v14_currentRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v36_tailIndex))))
    (_v33_split))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left _v10_previous _v30_index)) ((fun
    (_v31_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_left)) => rfl)) ((fun (_v32_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => rfl))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_left _v3_leftValues)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v10_previous (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v37_tailIndex))))) (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) (fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)))
    => (xmlSumElim% (_v3_leftValues) ((fun (_v39_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) =>
    (_v14_currentRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v39_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left _v10_previous _v38_index))))) (fun (_v40_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous) (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v10_previous)))
    => (xmlSumElim% (_v3_leftValues) ((fun (_v42_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) =>
    (_v14_currentRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v42_tailIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_left _v10_previous _v41_index))))) (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v40_replacement (_v14_currentRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_left
    _v3_leftValues) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v10_previous (fun (_v43_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v43_tailIndex))))) (_v13_induction (fun (_v44_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v44_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_left
    _v3_leftValues) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v10_previous (fun (_v45_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) =>
    (_v14_currentRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v45_tailIndex))))
    (_v14_currentRightValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_left
    _v3_leftValues) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v10_previous (fun (_v46_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v46_tailIndex)))) (_v14_currentRightValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous))))))) _v2_right) _v4_rightValues)

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterCosts

end
