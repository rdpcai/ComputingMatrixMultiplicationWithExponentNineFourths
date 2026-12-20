import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.Part1

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification

def foldExactStagesData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_nodeCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_stageCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_stages : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_stageCount))) (_v8_steps : (∀ (_v6_stage : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_stageCount)), (PSigma
    (fun (_v7_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_nodeCount) (_v5_stages
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v4_stageCount
    _v6_stage))) (_v5_stages (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_stageCount _v6_stage)))) => True)))) :
    (PSigma (fun (_v9_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_nodeCount _v4_stageCount)) (_v5_stages
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_stageCount))) (_v5_stages
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v4_stageCount)))) => True))
    :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v11_frames : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_index))), ((∀ (_v12_stage : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_index)), (PSigma (fun
    (_v13_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_nodeCount) (_v11_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v10_index _v12_stage)))
    (_v11_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_index _v12_stage)))) => True))) → (PSigma (fun
    (_v14_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_nodeCount _v10_index)) (_v11_frames
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_index))) (_v11_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v10_index)))) => True)))))
    (fun (_v15_frames : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v18_steps : (∀ (_v16_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (PSigma (fun
    (_v17_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_nodeCount) (_v15_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v16_stage))) (_v15_frames
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v16_stage))))
    => True)))) => (diagonalStageZeroData _v1_K _v2_ring (_v15_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_nodeCount))) (fun (_v19_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v24_induction : (∀ (_v20_frames :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous))), ((∀ (_v21_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_previous)), (PSigma (fun (_v22_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_nodeCount) (_v20_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v19_previous
    _v21_stage))) (_v20_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_previous _v21_stage)))) => True))) →
    (PSigma (fun (_v23_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_nodeCount _v19_previous)) (_v20_frames
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_previous))) (_v20_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v19_previous)))) =>
    True))))) => (fun (_v25_frames : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous)))) => (fun (_v28_steps : (∀ (_v26_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous))),
    (PSigma (fun (_v27_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_nodeCount) (_v25_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous) _v26_stage))) (_v25_frames
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous)
    _v26_stage)))) => True)))) => ((fun (_v31_witnessWithEvidence : (PSigma (fun (_v30_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_nodeCount) (_v25_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous)))) ((fun (_v29_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous))) =>
    (_v25_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v19_previous) _v29_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_previous)))) => True))) => ((fun
    (_v34_witnessWithEvidence : (PSigma (fun (_v33_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_nodeCount _v19_previous)) ((fun (_v32_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous))) =>
    (_v25_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v19_previous) _v32_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_previous))) (_v25_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous))))) => True))) => (diagonalStageSuccessorData _v1_K
    _v2_ring (_v25_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous))) ((fun (_v35_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous))) =>
    (_v25_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v19_previous) _v35_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_previous)) (_v25_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous))) _v3_nodeCount _v19_previous (PSigma.fst
    _v31_witnessWithEvidence) (PSigma.fst _v34_witnessWithEvidence))) (_v24_induction (fun (_v36_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previous))) =>
    (_v25_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v19_previous) _v36_position))) (fun (_v37_stage : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_previous)) =>
    (_v28_steps (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_previous _v37_stage)))))) (_v28_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_previous))))))) _v4_stageCount) _v5_stages _v8_steps)

theorem reserveDigitsFitInterpolationGridAtPowerAtOrder (_v1_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v2_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_rounds : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nonzero
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_rounds)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order)) (fun (_v5_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (PSigma.fst
    _v1_order) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (PSigma.fst _v1_order))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v1_order)) (fun (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v6_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (PSigma.fst _v1_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (PSigma.fst _v1_order) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (PSigma.fst _v1_order)
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (PSigma.fst _v1_order))) (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockBoundsAtOrder _v1_order
    _v2_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finite_orbit_power_monotonicity
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps))) (fun (_v7_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v7_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)) (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)))) (fun (_v8_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps))) _v4_nonzero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps)))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v1_order
    _v2_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order)))) (fun (_v9_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_changed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order)) (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order)))) (aWidthWithTwoDigitsHasAnExplicitPositivePredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))

theorem interpolationGeometryPaysCapacityAtPowerAtOrder (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) _v1_K _v2_ring _v3_order _v4_steps _v5_diagonalSize _v6_catalystSide _v7_resultSide)) (_v9_rounds :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_withinPower : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v9_rounds (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder
    _v3_order _v4_steps))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (PSigma.fst _v8_geometry)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v4_steps) _v9_rounds)) _v9_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_diagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v6_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v9_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationReserveAtOrder _v3_order
    _v4_steps) _v9_rounds))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CapacityArithmetic.compilerCatalystCapacity
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) _v4_steps _v9_rounds (PSigma.fst _v8_geometry) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v9_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder
    _v3_order _v4_steps) _v10_withinPower (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBoundsAtOrder _v3_order
    _v4_steps)))) (And.left (And.right (And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v8_geometry))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockLowerBoundAtOrder _v3_order
    _v4_steps)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v9_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder
    _v3_order _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v9_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v10_withinPower)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationNormalizationFitsBlockAtOrder
    _v3_order _v4_steps)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_diagonalSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (And.right (And.right (And.right (And.right (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v8_geometry))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationReserveAtOrder _v3_order
    _v4_steps) (And.left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationReserveBoundsAtOrder _v3_order
    _v4_steps)))

theorem squareBlockCount (_v1_copies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_copies _v1_copies) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v2_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_copies _v1_copies) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_copies) (fun
    (_v3_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_copies)
    _v1_copies) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_endpoint _v1_copies))) rfl _v1_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v1_copies)))

def joinStageReserves (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_source :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_middle :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_nodeCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_firstStep : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_nodeCount) _v3_source) _v4_middle)) (_v9_tail :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_tailLength) _v4_middle) _v5_target)) : (PSigma (fun (_v10_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_nodeCount _v7_tailLength)) _v3_source) _v5_target)) => True)) :=
  (PSigma.mk (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailLength _v6_nodeCount) (fun (_v11_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v11_rewriteNatural) _v3_source) _v5_target))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailLength _v6_nodeCount)) _v3_source)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_tailLength) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v6_nodeCount)) _v3_source) _v5_target
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailLength _v6_nodeCount))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_tailLength) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v6_nodeCount)) _v3_source _v3_source
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring _v7_tailLength _v6_nodeCount)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_source))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_tailLength) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v6_nodeCount)) _v3_source)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_tailLength) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_nodeCount) _v3_source)) _v5_target
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_tailLength) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v6_nodeCount) _v3_source)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_tailLength) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_nodeCount) _v3_source)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v7_tailLength) _v4_middle) _v5_target
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_tailLength) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v7_tailLength) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v6_nodeCount) _v3_source) _v4_middle
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_tailLength)) _v8_firstStep) _v9_tail))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_nodeCount _v7_tailLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v7_tailLength _v6_nodeCount)) True.intro)

def foldStageReserves (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_stageCount
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_stages : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_stageCount))) (_v5_sizes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_stageCount)) (_v8_steps : (∀ (_v6_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_stageCount)), (PSigma (fun (_v7_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring (_v5_sizes
    _v6_stage)) (_v4_stages (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    _v3_stageCount _v6_stage))) (_v4_stages (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_stageCount _v6_stage))))
    => True)))) : (PSigma (fun (_v9_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v3_stageCount
    _v5_sizes)) (_v4_stages (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_stageCount))) (_v4_stages
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v3_stageCount)))) => True))
    :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v11_frames : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_count))), (∀ (_v12_sizes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_count)), (∀ (_v15_steps : (∀ (_v13_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_count)), (PSigma (fun (_v14_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring (_v12_sizes
    _v13_stage)) (_v11_frames (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    _v10_count _v13_stage))) (_v11_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_count _v13_stage)))) =>
    True)))), (PSigma (fun (_v16_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v10_count
    _v12_sizes)) (_v11_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_count))) (_v11_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v10_count)))) => True))))))
    (fun (_v17_frames : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v18_sizes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v21_steps : (∀ (_v19_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (PSigma (fun
    (_v20_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring (_v18_sizes
    _v19_stage)) (_v17_frames (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v19_stage))) (_v17_frames
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v19_stage))))
    => True)))) => (diagonalStageZeroData _v1_K _v2_ring (_v17_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v22_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v29_induction : (∀ (_v23_frames :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous))), (∀ (_v24_sizes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_previous)), (∀
    (_v27_steps : (∀ (_v25_stage : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v22_previous)), (PSigma (fun
    (_v26_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring (_v24_sizes
    _v25_stage)) (_v23_frames (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    _v22_previous _v25_stage))) (_v23_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v22_previous _v25_stage))))
    => True)))), (PSigma (fun (_v28_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v22_previous
    _v24_sizes)) (_v23_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v22_previous))) (_v23_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v22_previous)))) =>
    True)))))) => (fun (_v30_frames : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous)))) => (fun (_v31_sizes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous))) => (fun (_v34_steps : (∀ (_v32_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous))),
    (PSigma (fun (_v33_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring (_v31_sizes
    _v32_stage)) (_v30_frames (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous) _v32_stage))) (_v30_frames
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous)
    _v32_stage)))) => True)))) => (joinStageReserves _v1_K _v2_ring (_v30_frames
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v22_previous))) ((fun (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous))) => (_v30_frames
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous)
    _v35_index))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v22_previous)) (_v30_frames
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous))) (_v31_sizes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v22_previous))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v22_previous (fun
    (_v36_stage : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v22_previous)) => (_v31_sizes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v22_previous _v36_stage)))) (PSigma.fst (_v34_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v22_previous))) (PSigma.fst (_v29_induction (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_previous))) =>
    (_v30_frames (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v22_previous) _v37_index))) (fun (_v38_stage : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v22_previous)) =>
    (_v31_sizes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v22_previous _v38_stage))) (fun (_v39_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v22_previous)) => (_v34_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v22_previous _v39_stage))))))))))) _v3_stageCount) _v4_stages
    _v5_sizes _v8_steps)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification

end
