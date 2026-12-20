import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part16

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

def midpointSquareLendsExactlyTheSixTwoLaneDots (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_dotWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_dotWidth _v3_dotWidth))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v4_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v4_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v5_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v6_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v7_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v6_second _v7_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v8_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v9_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v11_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v10_second _v11_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v13_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v15_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v14_second _v15_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v16_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v17_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v19_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v18_second _v19_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v20_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v21_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v22_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v23_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v22_second _v23_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v24_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v25_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v26_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v27_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v26_second _v27_third)))))))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_dotWidth _v3_dotWidth))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v28_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v29_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v30_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v31_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v30_second _v31_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v32_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v32_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v33_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v34_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v35_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v34_second _v35_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v36_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v36_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v37_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v38_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v39_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v38_second _v39_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v40_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v41_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v42_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v43_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v42_second _v43_third))))))))) ((fun (_v44_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v44_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v45_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v46_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v47_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v46_second _v47_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v48_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v48_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v49_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v50_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v51_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v50_second _v51_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v52_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v52_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v53_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v54_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v55_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v54_second _v55_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v56_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v57_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v58_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v59_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v58_second _v59_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v60_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v60_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v61_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v62_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v63_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v62_second _v63_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v64_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v64_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v65_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v66_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v67_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v66_second _v67_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v68_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v68_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v69_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v70_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v71_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v70_second _v71_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v72_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v72_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v73_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v74_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v75_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v74_second _v75_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_dotWidth _v3_dotWidth))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v76_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v76_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v77_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v78_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v79_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v78_second _v79_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v80_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v80_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v81_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v82_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v83_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v82_second _v83_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v84_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v84_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v85_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v86_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v87_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v86_second _v87_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v88_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v88_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v89_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v90_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v91_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v90_second _v91_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v92_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v92_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v93_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v94_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v95_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v94_second _v95_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v96_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v96_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v97_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v98_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v99_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v98_second _v99_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v100_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v100_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v101_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v102_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v103_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v102_second _v103_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v104_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v104_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v105_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v106_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v107_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v106_second _v107_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v108_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v108_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v109_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v110_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v111_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v110_second _v111_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v112_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v113_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v114_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v115_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v114_second _v115_third))))))))) ((fun (_v116_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v116_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v117_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v118_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v119_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v118_second _v119_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v120_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v120_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v121_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v122_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v123_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v122_second _v123_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_dotWidth _v3_dotWidth))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_dotWidth)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_dotWidth))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v124_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v124_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v125_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v126_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v127_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v126_second _v127_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v128_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v128_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v129_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v130_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v131_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v130_second _v131_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v132_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v132_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v133_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v134_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v135_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v134_second _v135_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v136_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v136_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v137_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v138_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v139_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v138_second _v139_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v140_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v140_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v141_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v142_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v143_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v142_second _v143_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v144_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v144_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v145_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v146_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v147_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v146_second _v147_third)))))))))))) (midpointSquareRestrictionSplitsTheExactProduct _v1_K
    _v2_ring _v3_dotWidth _v3_dotWidth)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v3_dotWidth) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v148_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v148_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v149_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v150_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v151_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v150_second _v151_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v152_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v152_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v153_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v154_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v155_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v154_second _v155_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v156_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v156_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v157_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v158_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v159_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v158_second _v159_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_dotWidth)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v160_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v160_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v161_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v162_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v163_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v162_second _v163_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v164_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v164_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v165_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v166_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v167_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v166_second _v167_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v168_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v168_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v169_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v170_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v171_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v170_second _v171_third))))))))))) (midpointSquareSplitsIntoTheExactThreeDots _v1_K _v2_ring
    _v3_dotWidth) (midpointSquareSplitsIntoTheExactThreeDots _v1_K _v2_ring _v3_dotWidth)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v172_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v172_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v173_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v174_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v175_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v174_second _v175_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v176_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v176_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v177_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v178_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v179_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v178_second _v179_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v180_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v180_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v181_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v182_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v183_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v182_second _v183_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v184_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v184_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v185_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v186_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v187_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v186_second _v187_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v188_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v188_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v189_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v190_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v191_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v190_second _v191_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v192_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v192_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v193_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v194_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v195_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v194_second _v195_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v196_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v196_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v197_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v198_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v199_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v198_second _v199_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v200_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v200_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v201_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v202_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v203_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v202_second _v203_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v204_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v204_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v205_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v206_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v207_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v206_second _v207_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v208_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v208_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v209_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v210_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v211_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v210_second _v211_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v212_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v212_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v213_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v214_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v215_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v214_second _v215_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v216_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v216_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v217_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v218_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v219_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v218_second _v219_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v220_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v220_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v221_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v222_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v223_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v222_second _v223_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v224_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v224_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v225_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v226_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v227_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v226_second _v227_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v228_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v228_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v229_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v230_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v231_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v230_second _v231_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v232_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v232_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v233_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v234_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v235_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v234_second _v235_third))))))))) ((fun (_v236_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v236_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v237_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v238_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v239_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v238_second _v239_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v240_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v240_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v241_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v242_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v243_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v242_second _v243_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v244_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v244_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v245_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v246_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v247_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v246_second _v247_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v248_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v248_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v249_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v250_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v251_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v250_second _v251_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v252_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v252_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v253_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v254_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v255_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v254_second _v255_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v256_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v256_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v257_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v258_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v259_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v258_second _v259_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v260_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v260_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v261_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v262_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v263_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v262_second _v263_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v264_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v264_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v265_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v266_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v267_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v266_second _v267_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v268_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v268_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v269_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v270_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v271_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v270_second _v271_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v272_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v272_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v273_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v274_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v275_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v274_second _v275_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v276_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v276_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v277_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v278_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v279_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v278_second _v279_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v280_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v280_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v281_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v282_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v283_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v282_second _v283_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v284_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v284_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v285_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v286_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v287_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v286_second _v287_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v288_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v288_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v289_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v290_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v291_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v290_second _v291_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v292_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v292_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v293_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v294_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v295_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v294_second _v295_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v296_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v296_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v297_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v298_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v299_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v298_second _v299_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v300_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v300_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v301_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v302_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v303_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v302_second _v303_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v304_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v304_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v305_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v306_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v307_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v306_second _v307_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v308_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v308_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v309_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v310_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v311_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v310_second _v311_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v312_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v312_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v313_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v314_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v315_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v314_second _v315_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v316_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v316_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v317_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v318_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v319_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v318_second _v319_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v320_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v320_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v321_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v322_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v323_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v322_second _v323_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v324_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v324_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v325_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v326_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v327_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v326_second _v327_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v328_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v328_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v329_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v330_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v331_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v330_second _v331_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v332_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v332_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v333_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v334_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v335_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v334_second _v335_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v336_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v336_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v337_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v338_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v339_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v338_second _v339_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v340_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v340_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v341_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v342_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v343_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v342_second _v343_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v344_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v344_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v345_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v346_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v347_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v346_second _v347_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v348_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v348_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v349_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v350_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v351_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v350_second _v351_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v352_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v352_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v353_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v354_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v355_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v354_second _v355_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v356_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v356_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v357_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v358_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v359_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v358_second _v359_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v360_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v360_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v361_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v362_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v363_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v362_second _v363_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v364_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v364_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v365_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v366_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v367_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v366_second _v367_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v368_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v368_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v369_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v370_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v371_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v370_second _v371_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v372_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v372_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v373_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v374_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v375_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v374_second _v375_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v376_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v376_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v377_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v378_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v379_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v378_second _v379_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v380_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v380_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v381_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v382_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v383_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v382_second _v383_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v384_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v384_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v385_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v386_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v387_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v386_second _v387_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v388_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v388_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v389_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v390_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v391_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v390_second _v391_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v392_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v392_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v393_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v394_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v395_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v394_second _v395_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v396_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v396_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v397_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v398_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v399_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v398_second _v399_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v400_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v400_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v401_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v402_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v403_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v402_second _v403_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v404_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v404_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v405_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v406_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v407_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v406_second _v407_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v408_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v408_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v409_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v410_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v411_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v410_second _v411_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v412_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v412_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v413_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v414_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v415_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v414_second _v415_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v416_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v416_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v417_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v418_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v419_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v418_second _v419_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v420_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v420_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v421_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v422_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v423_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v422_second _v423_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v424_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v424_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v425_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v426_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v427_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v426_second _v427_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v428_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v428_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v429_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v430_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v431_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v430_second _v431_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v432_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v432_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v433_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v434_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v435_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v434_second _v435_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v436_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v436_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v437_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v438_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v439_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v438_second _v439_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v440_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v440_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v441_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v442_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v443_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v442_second _v443_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v444_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v444_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v445_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v446_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v447_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v446_second _v447_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v448_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v448_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v449_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v450_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v451_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v450_second _v451_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v452_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v452_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v453_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v454_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v455_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v454_second _v455_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v456_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v456_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v457_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v458_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v459_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v458_second _v459_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v460_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v460_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v461_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v462_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v463_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v462_second _v463_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v464_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v464_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v465_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v466_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v467_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v466_second _v467_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v468_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v468_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v469_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v470_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v471_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v470_second _v471_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v472_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v472_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v473_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v474_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v475_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v474_second _v475_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v476_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v476_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v477_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v478_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v479_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v478_second _v479_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v480_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v480_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v481_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v482_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v483_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v482_second _v483_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v484_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v484_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v485_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v486_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v487_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v486_second _v487_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v488_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v488_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v489_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v490_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v491_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v490_second _v491_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v492_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v492_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v493_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v494_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v495_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v494_second _v495_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v496_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v496_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v497_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v498_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v499_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v498_second _v499_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v500_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v500_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v501_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v502_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v503_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v502_second _v503_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v504_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v504_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v505_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v506_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v507_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v506_second _v507_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v508_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v508_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v509_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v510_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v511_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v510_second _v511_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v512_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v512_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v513_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v514_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v515_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v514_second _v515_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v516_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v516_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v517_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v518_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v519_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v518_second _v519_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v520_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v520_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v521_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v522_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v523_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v522_second _v523_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v524_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v524_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v525_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v526_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v527_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v526_second _v527_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v528_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v528_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v529_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v530_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v531_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v530_second _v531_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v532_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v532_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v533_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v534_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v535_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v534_second _v535_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v536_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v536_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v537_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v538_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v539_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v538_second _v539_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v540_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v540_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v541_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v542_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v543_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v542_second _v543_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v544_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v544_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v545_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v546_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v547_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v546_second _v547_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v548_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v548_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v549_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v550_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v551_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v550_second _v551_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v552_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v552_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v553_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v554_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v555_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v554_second _v555_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v556_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v556_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v557_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v558_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v559_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v558_second _v559_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v560_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v560_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v561_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v562_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v563_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v562_second _v563_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v564_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v564_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v565_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v566_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v567_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v566_second _v567_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v568_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v568_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v569_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v570_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v571_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v570_second _v571_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v572_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v572_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v573_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v574_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v575_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v574_second _v575_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v576_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v576_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v577_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v578_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v579_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v578_second _v579_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v580_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v580_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v581_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v582_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v583_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v582_second _v583_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v584_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v584_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v585_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v586_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v587_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v586_second _v587_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v588_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v588_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v589_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v590_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v591_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v590_second _v591_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v592_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v592_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v593_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v594_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v595_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v594_second _v595_third)))))))) ((fun (_v596_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v596_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v597_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v598_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v599_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v598_second _v599_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v600_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v600_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v601_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v602_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v603_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v602_second _v603_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v604_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v604_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v605_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v606_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v607_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v606_second _v607_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v608_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v608_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v609_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v610_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v611_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v610_second _v611_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v612_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v612_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v613_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v614_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v615_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v614_second _v615_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v616_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v616_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v617_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v618_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v619_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v618_second _v619_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v620_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v620_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v621_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v622_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v623_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v622_second _v623_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v624_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v624_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v625_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v626_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v627_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v626_second _v627_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v628_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v628_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v629_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v630_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v631_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v630_second _v631_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v632_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v632_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v633_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v634_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v635_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v634_second _v635_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v636_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v636_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v637_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v638_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v639_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v638_second _v639_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v640_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v640_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v641_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v642_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v643_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v642_second _v643_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v644_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v644_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v645_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v646_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v647_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v646_second _v647_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v648_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v648_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v649_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v650_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v651_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v650_second _v651_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v652_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v652_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v653_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v654_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v655_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v654_second _v655_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v656_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v656_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v657_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v658_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v659_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v658_second _v659_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v660_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v660_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v661_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v662_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v663_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v662_second _v663_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    ((fun (_v664_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v664_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v665_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v666_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v667_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v666_second _v667_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v668_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v668_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v669_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v670_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v671_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v670_second _v671_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v672_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v672_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v673_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v674_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v675_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v674_second _v675_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v676_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v676_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v677_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v678_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v679_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v678_second _v679_third)))))))) ((fun (_v680_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v680_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v681_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v682_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v683_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v682_second _v683_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v684_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v684_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v685_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v686_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v687_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v686_second _v687_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v688_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v688_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v689_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v690_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v691_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v690_second _v691_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v692_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v692_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v693_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v694_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v695_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v694_second _v695_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v696_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v696_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v697_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v698_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v699_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v698_second _v699_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v700_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v700_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v701_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v702_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v703_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v702_second _v703_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v704_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v704_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v705_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v706_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v707_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v706_second _v707_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v708_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v708_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v709_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v710_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v711_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v710_second _v711_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v712_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v712_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v713_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v714_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v715_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v714_second _v715_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v716_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v716_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v717_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v718_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v719_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v718_second _v719_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v720_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v720_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v721_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v722_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v723_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v722_second _v723_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v724_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v724_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v725_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v726_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v727_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v726_second _v727_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v728_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v728_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v729_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v730_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v731_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v730_second _v731_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v732_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v732_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v733_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v734_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v735_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v734_second _v735_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v736_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v736_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v737_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v738_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v739_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v738_second _v739_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v740_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v740_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v741_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v742_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v743_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v742_second _v743_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v744_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v744_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v745_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v746_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v747_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v746_second _v747_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v748_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v748_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v749_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v750_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v751_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v750_second _v751_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v752_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v752_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v753_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v754_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v755_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v754_second _v755_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v756_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v756_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v757_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v758_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v759_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v758_second _v759_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v760_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v760_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v761_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v762_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v763_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v762_second _v763_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v764_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v764_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v765_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v766_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v767_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v766_second _v767_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v768_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v768_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v769_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v770_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v771_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v770_second _v771_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v772_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v772_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v773_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v774_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v775_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v774_second _v775_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v776_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v776_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v777_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v778_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v779_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v778_second _v779_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v780_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v780_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v781_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v782_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v783_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v782_second _v783_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v784_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v784_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v785_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v786_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v787_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v786_second _v787_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v788_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v788_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v789_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v790_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v791_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v790_second _v791_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v792_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v792_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v793_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v794_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v795_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v794_second _v795_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v796_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v796_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v797_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v798_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v799_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v798_second _v799_third)))))))) ((fun (_v800_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v800_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v801_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v802_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v803_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v802_second _v803_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v804_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v804_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v805_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v806_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v807_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v806_second _v807_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v808_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v808_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v809_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v810_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v811_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v810_second _v811_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v812_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v812_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v813_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v814_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v815_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v814_second _v815_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v816_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v816_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v817_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v818_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v819_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v818_second _v819_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v820_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v820_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v821_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v822_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v823_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v822_second _v823_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v824_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v824_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v825_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v826_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v827_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v826_second _v827_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v828_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v828_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v829_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v830_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v831_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v830_second _v831_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v832_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v832_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v833_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v834_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v835_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v834_second _v835_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v836_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v836_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v837_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v838_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v839_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v838_second _v839_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v840_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v840_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v841_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v842_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v843_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v842_second _v843_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v844_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v844_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v845_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v846_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v847_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v846_second _v847_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v848_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v848_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v849_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v850_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v851_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v850_second _v851_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v852_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v852_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v853_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v854_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v855_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v854_second _v855_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v856_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v856_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v857_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v858_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v859_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v858_second _v859_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v860_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v860_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v861_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v862_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v863_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v862_second _v863_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v864_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v864_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v865_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v866_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v867_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v866_second _v867_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    ((fun (_v868_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v868_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v869_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v870_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v871_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v870_second _v871_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v872_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v872_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v873_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v874_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v875_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v874_second _v875_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v876_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v876_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v877_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v878_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v879_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v878_second _v879_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v880_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v880_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v881_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v882_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v883_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v882_second _v883_third)))))))) ((fun (_v884_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v884_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v885_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v886_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v887_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v886_second _v887_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v888_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v888_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v889_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v890_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v891_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v890_second _v891_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v892_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v892_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v893_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v894_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v895_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v894_second _v895_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v896_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v896_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v897_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v898_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v899_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v898_second _v899_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v900_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v900_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v901_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v902_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v903_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v902_second _v903_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v904_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v904_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v905_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v906_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v907_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v906_second _v907_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v908_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v908_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v909_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v910_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v911_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v910_second _v911_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v912_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v912_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v913_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v914_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v915_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v914_second _v915_third))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v916_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v916_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v917_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v918_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v919_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v918_second _v919_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v920_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v920_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v921_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v922_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v923_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v922_second _v923_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v924_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v924_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v925_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v926_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v927_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v926_second _v927_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v928_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v928_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v929_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v930_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v931_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v930_second _v931_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v932_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v932_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v933_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v934_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v935_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v934_second _v935_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v936_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v936_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v937_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v938_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v939_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v938_second _v939_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v940_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v940_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v941_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v942_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v943_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v942_second _v943_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v944_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v944_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v945_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v946_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v947_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v946_second _v947_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v948_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v948_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v949_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v950_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v951_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v950_second _v951_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v952_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v952_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v953_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v954_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v955_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v954_second _v955_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v956_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v956_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v957_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v958_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v959_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v958_second _v959_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v960_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v960_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v961_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v962_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v963_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v962_second _v963_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v964_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v964_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v965_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v966_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v967_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v966_second _v967_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v968_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v968_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v969_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v970_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v971_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v970_second _v971_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v972_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v972_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v973_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v974_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v975_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v974_second _v975_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v976_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v976_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v977_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v978_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v979_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v978_second _v979_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v980_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v980_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v981_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v982_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v983_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v982_second _v983_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v984_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v984_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v985_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v986_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v987_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v986_second _v987_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    ((fun (_v988_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v988_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v989_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v990_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v991_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v990_second _v991_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v992_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v992_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v993_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v994_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v995_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v994_second _v995_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v996_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v996_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v997_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v998_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v999_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v998_second _v999_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1000_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1000_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1001_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1002_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1003_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1002_second _v1003_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1004_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1004_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1005_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1006_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1007_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1006_second _v1007_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1008_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1008_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1009_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1010_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1011_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1010_second _v1011_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v1012_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1012_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1013_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1014_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1015_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1014_second _v1015_third)))))))) ((fun (_v1016_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1016_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1017_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1018_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1019_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1018_second _v1019_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1020_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1020_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1021_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1022_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1023_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1022_second _v1023_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1024_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1024_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1025_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1026_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1027_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1026_second _v1027_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1028_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1028_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1029_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1030_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1031_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1030_second _v1031_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1032_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1032_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1033_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1034_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1035_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1034_second _v1035_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1036_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1036_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1037_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1038_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1039_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1038_second _v1039_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1040_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1040_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1041_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1042_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1043_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1042_second _v1043_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1044_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1044_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1045_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1046_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1047_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1046_second _v1047_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1048_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1048_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1049_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1050_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1051_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1050_second _v1051_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1052_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1052_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1053_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1054_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1055_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1054_second _v1055_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1056_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1056_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1057_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1058_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1059_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1058_second _v1059_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v1060_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1060_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1061_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1062_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1063_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1062_second _v1063_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1064_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1064_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1065_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1066_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1067_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1066_second _v1067_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1068_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1068_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1069_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1070_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1071_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1070_second _v1071_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1072_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1072_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1073_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1074_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1075_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1074_second _v1075_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1076_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1076_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1077_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1078_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1079_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1078_second _v1079_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1080_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1080_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1081_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1082_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1083_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1082_second _v1083_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1084_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1084_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1085_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1086_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1087_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1086_second _v1087_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1088_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1088_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1089_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1090_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1091_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1090_second _v1091_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1092_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1092_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1093_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1094_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1095_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1094_second _v1095_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1096_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1096_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1097_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1098_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1099_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1098_second _v1099_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1100_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1100_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1101_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1102_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1103_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1102_second _v1103_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1104_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1104_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1105_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1106_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1107_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1106_second _v1107_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1108_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1108_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1109_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1110_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1111_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1110_second _v1111_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1112_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1113_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1114_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1115_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1114_second _v1115_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1116_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1116_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1117_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1118_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1119_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1118_second _v1119_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1120_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1120_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1121_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1122_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1123_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1122_second _v1123_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1124_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1124_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1125_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1126_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1127_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1126_second _v1127_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1128_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1128_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1129_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1130_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1131_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1130_second _v1131_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1132_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1132_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1133_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1134_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1135_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1134_second _v1135_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1136_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1136_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1137_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1138_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1139_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1138_second _v1139_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1140_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1140_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1141_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1142_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1143_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1142_second _v1143_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1144_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1144_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1145_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1146_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1147_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1146_second _v1147_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1148_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1148_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1149_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1150_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1151_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1150_second _v1151_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1152_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1152_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1153_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1154_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1155_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1154_second _v1155_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1156_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1156_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1157_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1158_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1159_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1158_second _v1159_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1160_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1160_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1161_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1162_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1163_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1162_second _v1163_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1164_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1164_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1165_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1166_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1167_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1166_second _v1167_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1168_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1168_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1169_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1170_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1171_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1170_second _v1171_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1172_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1172_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1173_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1174_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1175_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1174_second _v1175_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1176_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1176_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1177_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1178_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1179_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1178_second _v1179_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1180_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1180_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1181_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1182_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1183_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1182_second _v1183_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1184_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1184_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1185_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1186_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1187_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1186_second _v1187_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1188_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1188_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1189_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1190_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1191_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1190_second _v1191_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1192_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1192_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1193_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1194_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1195_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1194_second _v1195_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1196_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1196_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1197_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1198_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1199_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1198_second _v1199_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1200_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1200_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1201_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1202_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1203_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1202_second _v1203_third)))))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v1204_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1204_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1205_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1206_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1207_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1206_second _v1207_third)))))))) ((fun (_v1208_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1208_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1209_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1210_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1211_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1210_second _v1211_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1212_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1212_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1213_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1214_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1215_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1214_second _v1215_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1216_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1216_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1217_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1218_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1219_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1218_second _v1219_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1220_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1220_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1221_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1222_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1223_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1222_second _v1223_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1224_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1224_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1225_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1226_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1227_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1226_second _v1227_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1228_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1228_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1229_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1230_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1231_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1230_second _v1231_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1232_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1232_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1233_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1234_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1235_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1234_second _v1235_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1236_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1236_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1237_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1238_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1239_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1238_second _v1239_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1240_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1240_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1241_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1242_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1243_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1242_second _v1243_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1244_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1244_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1245_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1246_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1247_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1246_second _v1247_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1248_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1248_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1249_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1250_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1251_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1250_second _v1251_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v1252_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1252_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1253_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1254_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1255_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1254_second _v1255_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1256_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1256_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1257_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1258_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1259_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1258_second _v1259_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1260_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1260_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1261_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1262_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1263_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1262_second _v1263_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1264_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1264_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1265_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1266_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1267_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1266_second _v1267_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1268_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1268_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1269_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1270_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1271_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1270_second _v1271_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1272_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1272_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1273_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1274_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1275_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1274_second _v1275_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1276_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1276_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1277_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1278_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1279_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1278_second _v1279_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1280_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1280_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1281_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1282_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1283_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1282_second _v1283_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1284_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1284_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1285_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1286_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1287_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1286_second _v1287_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1288_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1288_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1289_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1290_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1291_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1290_second _v1291_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1292_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1292_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1293_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1294_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1295_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1294_second _v1295_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1296_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1296_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1297_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1298_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1299_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1298_second _v1299_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1300_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1300_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1301_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1302_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1303_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1302_second _v1303_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1304_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1304_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1305_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1306_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1307_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1306_second _v1307_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1308_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1308_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1309_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1310_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1311_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1310_second _v1311_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1312_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1312_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1313_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1314_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1315_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1314_second _v1315_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1316_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1316_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1317_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1318_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1319_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1318_second _v1319_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1320_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1320_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1321_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1322_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1323_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1322_second _v1323_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1324_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1324_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1325_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1326_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1327_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1326_second _v1327_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1328_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1328_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1329_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1330_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1331_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1330_second _v1331_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1332_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1332_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1333_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1334_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1335_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1334_second _v1335_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1336_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1336_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1337_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1338_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1339_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1338_second _v1339_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1340_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1340_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1341_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1342_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1343_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1342_second _v1343_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1344_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1344_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1345_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1346_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1347_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1346_second _v1347_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1348_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1348_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1349_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1350_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1351_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1350_second _v1351_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1352_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1352_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1353_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1354_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1355_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1354_second _v1355_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1356_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1356_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1357_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1358_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1359_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1358_second _v1359_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1360_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1360_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1361_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1362_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1363_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1362_second _v1363_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1364_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1364_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1365_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1366_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1367_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1366_second _v1367_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1368_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1368_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1369_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1370_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1371_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1370_second _v1371_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1372_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1372_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1373_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1374_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1375_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1374_second _v1375_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1376_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1376_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1377_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1378_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1379_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1378_second _v1379_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1380_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1380_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1381_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1382_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1383_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1382_second _v1383_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1384_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1384_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1385_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1386_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1387_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1386_second _v1387_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1388_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1388_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1389_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1390_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1391_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1390_second _v1391_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1392_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1392_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1393_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1394_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1395_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1394_second _v1395_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1396_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1396_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1397_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1398_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1399_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1398_second _v1399_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1400_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1400_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1401_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1402_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1403_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1402_second _v1403_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1404_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1404_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1405_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1406_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1407_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1406_second _v1407_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1408_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1408_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1409_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1410_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1411_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1410_second _v1411_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1412_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1412_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1413_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1414_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1415_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1414_second _v1415_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1416_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1416_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1417_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1418_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1419_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1418_second _v1419_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1420_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1420_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1421_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1422_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1423_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1422_second _v1423_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1424_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1424_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1425_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1426_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1427_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1426_second _v1427_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1428_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1428_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1429_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1430_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1431_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1430_second _v1431_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1432_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1432_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1433_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1434_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1435_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1434_second _v1435_third)))))))))))) (packedProductSwap _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1436_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1436_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1437_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1438_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1439_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1438_second _v1439_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1440_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1440_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1441_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1442_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1443_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1442_second _v1443_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1444_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1444_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1445_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1446_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1447_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1446_second _v1447_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1448_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1448_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1449_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1450_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1451_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1450_second _v1451_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1452_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1452_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1453_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1454_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1455_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1454_second _v1455_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1456_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1456_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1457_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1458_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1459_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1458_second _v1459_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1460_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1460_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1461_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1462_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1463_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1462_second _v1463_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1464_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1464_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1465_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1466_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1467_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1466_second _v1467_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1468_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1468_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1469_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1470_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1471_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1470_second _v1471_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1472_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1472_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1473_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1474_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1475_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1474_second _v1475_third))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v1476_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1476_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1477_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1478_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1479_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1478_second _v1479_third)))))))) ((fun (_v1480_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1480_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1481_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1482_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1483_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1482_second _v1483_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1484_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1484_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1485_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1486_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1487_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1486_second _v1487_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1488_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1488_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1489_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1490_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1491_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1490_second _v1491_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1492_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1492_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1493_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1494_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1495_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1494_second _v1495_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1496_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1496_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1497_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1498_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1499_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1498_second _v1499_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1500_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1500_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1501_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1502_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1503_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1502_second _v1503_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1504_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1504_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1505_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1506_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1507_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1506_second _v1507_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1508_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1508_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1509_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1510_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1511_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1510_second _v1511_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1512_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1512_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1513_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1514_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1515_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1514_second _v1515_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1516_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1516_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1517_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1518_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1519_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1518_second _v1519_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1520_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1520_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1521_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1522_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1523_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1522_second _v1523_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v1524_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1524_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1525_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1526_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1527_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1526_second _v1527_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1528_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1528_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1529_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1530_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1531_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1530_second _v1531_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1532_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1532_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1533_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1534_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1535_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1534_second _v1535_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1536_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1536_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1537_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1538_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1539_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1538_second _v1539_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1540_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1540_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1541_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1542_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1543_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1542_second _v1543_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1544_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1544_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1545_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1546_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1547_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1546_second _v1547_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1548_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1548_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1549_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1550_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1551_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1550_second _v1551_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1552_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1552_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1553_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1554_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1555_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1554_second _v1555_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1556_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1556_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1557_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1558_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1559_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1558_second _v1559_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1560_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1560_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1561_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1562_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1563_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1562_second _v1563_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1564_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1564_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1565_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1566_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1567_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1566_second _v1567_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1568_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1568_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1569_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1570_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1571_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1570_second _v1571_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1572_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1572_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1573_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1574_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1575_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1574_second _v1575_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1576_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1576_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1577_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1578_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1579_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1578_second _v1579_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1580_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1580_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1581_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1582_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1583_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1582_second _v1583_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1584_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1584_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1585_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1586_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1587_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1586_second _v1587_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1588_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1588_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1589_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1590_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1591_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1590_second _v1591_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1592_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1592_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1593_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1594_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1595_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1594_second _v1595_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1596_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1596_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1597_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1598_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1599_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1598_second _v1599_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1600_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1600_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1601_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1602_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1603_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1602_second _v1603_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1604_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1604_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1605_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1606_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1607_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1606_second _v1607_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1608_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1608_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1609_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1610_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1611_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1610_second _v1611_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1612_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1612_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1613_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1614_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1615_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1614_second _v1615_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1616_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1616_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1617_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1618_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1619_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1618_second _v1619_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1620_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1620_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1621_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1622_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1623_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1622_second _v1623_third))))))))) ((fun (_v1624_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1624_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1625_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1626_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1627_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1626_second _v1627_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1628_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1628_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1629_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1630_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1631_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1630_second _v1631_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1632_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1632_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1633_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1634_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1635_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1634_second _v1635_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1636_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1636_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1637_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1638_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1639_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1638_second _v1639_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1640_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1640_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1641_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1642_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1643_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1642_second _v1643_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1644_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1644_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1645_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1646_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1647_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1646_second _v1647_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1648_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1648_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1649_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1650_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1651_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1650_second _v1651_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1652_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1652_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1653_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1654_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1655_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1654_second _v1655_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1656_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1656_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1657_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1658_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1659_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1658_second _v1659_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1660_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1660_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1661_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1662_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1663_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1662_second _v1663_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1664_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1664_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1665_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1666_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1667_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1666_second _v1667_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1668_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1668_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1669_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1670_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1671_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1670_second _v1671_third))))))))) ((fun (_v1672_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1672_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1673_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1674_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1675_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1674_second _v1675_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1676_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1676_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1677_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1678_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1679_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1678_second _v1679_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring ((fun (_v1680_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1680_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1681_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1682_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1683_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1682_second _v1683_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1684_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1684_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1685_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1686_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1687_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1686_second _v1687_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1688_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1688_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1689_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1690_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1691_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1690_second _v1691_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1692_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1692_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1693_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1694_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1695_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1694_second _v1695_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1696_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1696_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1697_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1698_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1699_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1698_second _v1699_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1700_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1700_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1701_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1702_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1703_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1702_second _v1703_third))))))))) ((fun (_v1704_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1704_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1705_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1706_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1707_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1706_second _v1707_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1708_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1708_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1709_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1710_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1711_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1710_second _v1711_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1712_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1712_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1713_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1714_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1715_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1714_second _v1715_third)))))))))) (packedProductSwap _v1_K _v2_ring ((fun (_v1716_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1716_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1717_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1718_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1719_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1718_second _v1719_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1720_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1720_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1721_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1722_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1723_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1722_second _v1723_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1724_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1724_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1725_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1726_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1727_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1726_second _v1727_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1728_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1728_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1729_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1730_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1731_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1730_second _v1731_third))))))))) ((fun (_v1732_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1732_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1733_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1734_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1735_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1734_second _v1735_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1736_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1736_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1737_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1738_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1739_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1738_second _v1739_third))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1740_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1740_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1741_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1742_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1743_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1742_second _v1743_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1744_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1744_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1745_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1746_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1747_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1746_second _v1747_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1748_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1748_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1749_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1750_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1751_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1750_second _v1751_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1752_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1752_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1753_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1754_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1755_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1754_second _v1755_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1756_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1756_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1757_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1758_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1759_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1758_second _v1759_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1760_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1760_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1761_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1762_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1763_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1762_second _v1763_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1764_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1764_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1765_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1766_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1767_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1766_second _v1767_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1768_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1768_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1769_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1770_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1771_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1770_second _v1771_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1772_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1772_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1773_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1774_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1775_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1774_second _v1775_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1776_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1776_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1777_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1778_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1779_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1778_second _v1779_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1780_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1780_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1781_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1782_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1783_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1782_second _v1783_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1784_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1784_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1785_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1786_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1787_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1786_second _v1787_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1788_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1788_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1789_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1790_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1791_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1790_second _v1791_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1792_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1792_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1793_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1794_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1795_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1794_second _v1795_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1796_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1796_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1797_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1798_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1799_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1798_second _v1799_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1800_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1800_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1801_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1802_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1803_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1802_second _v1803_third))))))))) ((fun (_v1804_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1804_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1805_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1806_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1807_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1806_second _v1807_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1808_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1808_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1809_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1810_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1811_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1810_second _v1811_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1812_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1812_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1813_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1814_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1815_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1814_second _v1815_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1816_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1816_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1817_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1818_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1819_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1818_second _v1819_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1820_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1820_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1821_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1822_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1823_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1822_second _v1823_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1824_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1824_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1825_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1826_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1827_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1826_second _v1827_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1828_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1828_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1829_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1830_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1831_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1830_second _v1831_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1832_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1832_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1833_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1834_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1835_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1834_second _v1835_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1836_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1836_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1837_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1838_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1839_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1838_second _v1839_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1840_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1840_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1841_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1842_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1843_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1842_second _v1843_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1844_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1844_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1845_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1846_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1847_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1846_second _v1847_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1848_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1848_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1849_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1850_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1851_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1850_second _v1851_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1852_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1852_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1853_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1854_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1855_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1854_second _v1855_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1856_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1856_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1857_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1858_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1859_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1858_second _v1859_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1860_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1860_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1861_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1862_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1863_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1862_second _v1863_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1864_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1864_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1865_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1866_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1867_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1866_second _v1867_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1868_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1868_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1869_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1870_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1871_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1870_second _v1871_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1872_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1872_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1873_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1874_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1875_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1874_second _v1875_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1876_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1876_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1877_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1878_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1879_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1878_second _v1879_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1880_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1880_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1881_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1882_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1883_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1882_second _v1883_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v1884_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1884_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1885_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1886_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1887_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1886_second _v1887_third)))))))) ((fun (_v1888_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1888_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1889_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1890_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1891_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1890_second _v1891_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1892_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1892_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1893_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1894_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1895_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1894_second _v1895_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1896_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1896_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1897_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1898_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1899_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1898_second _v1899_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1900_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1900_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1901_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1902_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1903_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1902_second _v1903_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1904_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1904_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1905_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1906_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1907_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1906_second _v1907_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1908_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1908_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1909_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1910_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1911_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1910_second _v1911_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1912_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1912_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1913_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1914_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1915_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1914_second _v1915_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1916_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1916_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1917_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1918_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1919_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1918_second _v1919_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1920_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1920_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1921_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1922_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1923_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1922_second _v1923_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1924_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1924_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1925_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1926_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1927_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1926_second _v1927_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1928_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1928_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1929_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1930_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1931_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1930_second _v1931_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v1932_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1932_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1933_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1934_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1935_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1934_second _v1935_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1936_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1936_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1937_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1938_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1939_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1938_second _v1939_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1940_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1940_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1941_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1942_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1943_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1942_second _v1943_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1944_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1944_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1945_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1946_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1947_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1946_second _v1947_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1948_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1948_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1949_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1950_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1951_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1950_second _v1951_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1952_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1952_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1953_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1954_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1955_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1954_second _v1955_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1956_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1956_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1957_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1958_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1959_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1958_second _v1959_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1960_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1960_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1961_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1962_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1963_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1962_second _v1963_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1964_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1964_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1965_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1966_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1967_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1966_second _v1967_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1968_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1968_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1969_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1970_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1971_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1970_second _v1971_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1972_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1972_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1973_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1974_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1975_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1974_second _v1975_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1976_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1976_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1977_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1978_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1979_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1978_second _v1979_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1980_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1980_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1981_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1982_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1983_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1982_second _v1983_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1984_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1984_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1985_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1986_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1987_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1986_second _v1987_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v1988_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1988_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1989_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1990_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1991_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1990_second _v1991_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v1992_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1992_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1993_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1994_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1995_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1994_second _v1995_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v1996_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v1996_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v1997_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v1998_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v1999_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v1998_second _v1999_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2000_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2000_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2001_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2002_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2003_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2002_second _v2003_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2004_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2004_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2005_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2006_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2007_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2006_second _v2007_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2008_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2008_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2009_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2010_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2011_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2010_second _v2011_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2012_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2012_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2013_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2014_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2015_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2014_second _v2015_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2016_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2016_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2017_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2018_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2019_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2018_second _v2019_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2020_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2020_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2021_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2022_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2023_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2022_second _v2023_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2024_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2024_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2025_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2026_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2027_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2026_second _v2027_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2028_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2028_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2029_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2030_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2031_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2030_second _v2031_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2032_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2032_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2033_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2034_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2035_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2034_second _v2035_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2036_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2036_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2037_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2038_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2039_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2038_second _v2039_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2040_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2040_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2041_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2042_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2043_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2042_second _v2043_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2044_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2044_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2045_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2046_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2047_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2046_second _v2047_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2048_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2048_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2049_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2050_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2051_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2050_second _v2051_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2052_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2052_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2053_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2054_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2055_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2054_second _v2055_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2056_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2056_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2057_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2058_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2059_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2058_second _v2059_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2060_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2060_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2061_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2062_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2063_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2062_second _v2063_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2064_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2064_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2065_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2066_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2067_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2066_second _v2067_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2068_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2068_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2069_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2070_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2071_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2070_second _v2071_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2072_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2072_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2073_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2074_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2075_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2074_second _v2075_third)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring ((fun (_v2076_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2076_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2077_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2078_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2079_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2078_second _v2079_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2080_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2080_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2081_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2082_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2083_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2082_second _v2083_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2084_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2084_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2085_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2086_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2087_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2086_second _v2087_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2088_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2088_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2089_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2090_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2091_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2090_second _v2091_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2092_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2092_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2093_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2094_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2095_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2094_second _v2095_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2096_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2096_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2097_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2098_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2099_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2098_second _v2099_third))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2100_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2100_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2101_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2102_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2103_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2102_second _v2103_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2104_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2104_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2105_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2106_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2107_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2106_second _v2107_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2108_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2108_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2109_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2110_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2111_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2110_second _v2111_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2112_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2113_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2114_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2115_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2114_second _v2115_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2116_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2116_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2117_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2118_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2119_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2118_second _v2119_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2120_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2120_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2121_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2122_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2123_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2122_second _v2123_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2124_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2124_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2125_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2126_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2127_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2126_second _v2127_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2128_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2128_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2129_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2130_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2131_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2130_second _v2131_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2132_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2132_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2133_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2134_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2135_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2134_second _v2135_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2136_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2136_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2137_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2138_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2139_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2138_second _v2139_third))))))))) ((fun (_v2140_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2140_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2141_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2142_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2143_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2142_second _v2143_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2144_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2144_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2145_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2146_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2147_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2146_second _v2147_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2148_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2148_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2149_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2150_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2151_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2150_second _v2151_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2152_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2152_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2153_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2154_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2155_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2154_second _v2155_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2156_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2156_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2157_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2158_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2159_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2158_second _v2159_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2160_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2160_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2161_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2162_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2163_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2162_second _v2163_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2164_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2164_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2165_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2166_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2167_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2166_second _v2167_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2168_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2168_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2169_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2170_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2171_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2170_second _v2171_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2172_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2172_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2173_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2174_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2175_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2174_second _v2175_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2176_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2176_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2177_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2178_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2179_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2178_second _v2179_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2180_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2180_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2181_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2182_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2183_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2182_second _v2183_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2184_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2184_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2185_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2186_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2187_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2186_second _v2187_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2188_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2188_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2189_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2190_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2191_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2190_second _v2191_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2192_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2192_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2193_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2194_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2195_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2194_second _v2195_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2196_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2196_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2197_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2198_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2199_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2198_second _v2199_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2200_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2200_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2201_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2202_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2203_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2202_second _v2203_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2204_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2204_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2205_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2206_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2207_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2206_second _v2207_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2208_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2208_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2209_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2210_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2211_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2210_second _v2211_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2212_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2212_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2213_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2214_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2215_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2214_second _v2215_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2216_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2216_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2217_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2218_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2219_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2218_second _v2219_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v2220_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2220_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2221_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2222_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2223_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2222_second _v2223_third)))))))) ((fun (_v2224_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2224_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2225_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2226_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2227_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2226_second _v2227_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2228_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2228_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2229_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2230_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2231_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2230_second _v2231_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2232_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2232_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2233_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2234_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2235_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2234_second _v2235_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2236_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2236_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2237_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2238_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2239_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2238_second _v2239_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2240_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2240_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2241_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2242_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2243_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2242_second _v2243_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v2244_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2244_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2245_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2246_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2247_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2246_second _v2247_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2248_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2248_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2249_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2250_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2251_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2250_second _v2251_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2252_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2252_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2253_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2254_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2255_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2254_second _v2255_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring ((fun (_v2256_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2256_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2257_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2258_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2259_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2258_second _v2259_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2260_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2260_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2261_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2262_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2263_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2262_second _v2263_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2264_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2264_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2265_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2266_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2267_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2266_second _v2267_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2268_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2268_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2269_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2270_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2271_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2270_second _v2271_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2272_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2272_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2273_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2274_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2275_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2274_second _v2275_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2276_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2276_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2277_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2278_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2279_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2278_second _v2279_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2280_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2280_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2281_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2282_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2283_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2282_second _v2283_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2284_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2284_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2285_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2286_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2287_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2286_second _v2287_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2288_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2288_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2289_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2290_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2291_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2290_second _v2291_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2292_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2292_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2293_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2294_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2295_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2294_second _v2295_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2296_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2296_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2297_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2298_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2299_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2298_second _v2299_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2300_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2300_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2301_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2302_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2303_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2302_second _v2303_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2304_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2304_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2305_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2306_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2307_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2306_second _v2307_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2308_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2308_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2309_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2310_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2311_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2310_second _v2311_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2312_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2312_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2313_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2314_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2315_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2314_second _v2315_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2316_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2316_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2317_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2318_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2319_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2318_second _v2319_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2320_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2320_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2321_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2322_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2323_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2322_second _v2323_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v2324_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2324_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2325_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2326_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2327_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2326_second _v2327_third)))))))) ((fun (_v2328_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2328_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2329_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2330_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2331_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2330_second _v2331_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2332_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2332_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2333_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2334_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2335_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2334_second _v2335_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2336_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2336_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2337_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2338_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2339_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2338_second _v2339_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v2340_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2340_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2341_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2342_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2343_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2342_second _v2343_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2344_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2344_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2345_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2346_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2347_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2346_second _v2347_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2348_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2348_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2349_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2350_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2351_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2350_second _v2351_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2352_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2352_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2353_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2354_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2355_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2354_second _v2355_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2356_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2356_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2357_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2358_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2359_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2358_second _v2359_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2360_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2360_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2361_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2362_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2363_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2362_second _v2363_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2364_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2364_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2365_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2366_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2367_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2366_second _v2367_third))))))))) ((fun (_v2368_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2368_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2369_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2370_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2371_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2370_second _v2371_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2372_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2372_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2373_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2374_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2375_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2374_second _v2375_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2376_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2376_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2377_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2378_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2379_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2378_second _v2379_third))))))))) ((fun (_v2380_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2380_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2381_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2382_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2383_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2382_second _v2383_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2384_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2384_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2385_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2386_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2387_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2386_second _v2387_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2388_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2388_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2389_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2390_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2391_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2390_second _v2391_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2392_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2392_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2393_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2394_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2395_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2394_second _v2395_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2396_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2396_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2397_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2398_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2399_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2398_second _v2399_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2400_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2400_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2401_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2402_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2403_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2402_second _v2403_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2404_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2404_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2405_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2406_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2407_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2406_second _v2407_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2408_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2408_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2409_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2410_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2411_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2410_second _v2411_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2412_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2412_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2413_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2414_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2415_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2414_second _v2415_third))))))))) ((fun (_v2416_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2416_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2417_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2418_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2419_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2418_second _v2419_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2420_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2420_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2421_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2422_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2423_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2422_second _v2423_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2424_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2424_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2425_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2426_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2427_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2426_second _v2427_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2428_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2428_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2429_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2430_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2431_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2430_second _v2431_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2432_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2432_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2433_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2434_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2435_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2434_second _v2435_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2436_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2436_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2437_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2438_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2439_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2438_second _v2439_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2440_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2440_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2441_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2442_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2443_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2442_second _v2443_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2444_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2444_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2445_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2446_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2447_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2446_second _v2447_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2448_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2448_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2449_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2450_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2451_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2450_second _v2451_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2452_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2452_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2453_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2454_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2455_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2454_second _v2455_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2456_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2456_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2457_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2458_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2459_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2458_second _v2459_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2460_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2460_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2461_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2462_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2463_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2462_second _v2463_third))))))))) ((fun (_v2464_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2464_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2465_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2466_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2467_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2466_second _v2467_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2468_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2468_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2469_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2470_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2471_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2470_second _v2471_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2472_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2472_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2473_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2474_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2475_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2474_second _v2475_third))))))))) ((fun (_v2476_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2476_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2477_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2478_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2479_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2478_second _v2479_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2480_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2480_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2481_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2482_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2483_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2482_second _v2483_third))))))))) ((fun (_v2484_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2484_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2485_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2486_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2487_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2486_second _v2487_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2488_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2488_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2489_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2490_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2491_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2490_second _v2491_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2492_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2492_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2493_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2494_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2495_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2494_second _v2495_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2496_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2496_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2497_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2498_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2499_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2498_second _v2499_third))))))))) ((fun (_v2500_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2500_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2501_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2502_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2503_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2502_second _v2503_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2504_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2504_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2505_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2506_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2507_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2506_second _v2507_third))))))))) ((fun (_v2508_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2508_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2509_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2510_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2511_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2510_second _v2511_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2512_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2512_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2513_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2514_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2515_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2514_second _v2515_third))))))))) ((fun (_v2516_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2516_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2517_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2518_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2519_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2518_second _v2519_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2520_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2520_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2521_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2522_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2523_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2522_second _v2523_third))))))))) ((fun (_v2524_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2524_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2525_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2526_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2527_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2526_second _v2527_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2528_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2528_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2529_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2530_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2531_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2530_second _v2531_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2532_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2532_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2533_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2534_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2535_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2534_second _v2535_third))))))))) ((fun (_v2536_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2536_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2537_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2538_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2539_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2538_second _v2539_third)))))))) ((fun (_v2540_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2540_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2541_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2542_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2543_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2542_second _v2543_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2544_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2544_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2545_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2546_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2547_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2546_second _v2547_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring ((fun (_v2548_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2548_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2549_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2550_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2551_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2550_second _v2551_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2552_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2552_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2553_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2554_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2555_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2554_second _v2555_third)))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2556_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2556_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2557_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2558_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2559_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2558_second _v2559_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2560_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2560_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2561_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2562_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2563_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2562_second _v2563_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2564_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2564_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2565_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2566_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2567_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2566_second _v2567_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2568_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2568_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2569_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2570_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2571_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2570_second _v2571_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2572_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2572_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2573_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2574_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2575_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2574_second _v2575_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v2576_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2576_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2577_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2578_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2579_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2578_second _v2579_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2580_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2580_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2581_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2582_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2583_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2582_second _v2583_third))))))))) ((fun (_v2584_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2584_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2585_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2586_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2587_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2586_second _v2587_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2588_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2588_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2589_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2590_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2591_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2590_second _v2591_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2592_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2592_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2593_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2594_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2595_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2594_second _v2595_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v2596_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2596_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2597_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2598_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2599_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2598_second _v2599_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2600_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2600_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2601_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2602_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2603_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2602_second _v2603_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2604_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2604_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2605_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2606_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2607_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2606_second _v2607_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2608_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2608_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2609_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2610_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2611_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2610_second _v2611_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v2612_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2612_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2613_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2614_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2615_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2614_second _v2615_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2616_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2616_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2617_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2618_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2619_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2618_second _v2619_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2620_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2620_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2621_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2622_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2623_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2622_second _v2623_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v2624_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2624_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2625_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2626_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2627_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2626_second _v2627_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v2628_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2628_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2629_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2630_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2631_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2630_second _v2631_third)))))))) ((fun (_v2632_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2632_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2633_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2634_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2635_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2634_second _v2635_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2636_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2636_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2637_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2638_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2639_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2638_second _v2639_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2640_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2640_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2641_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2642_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2643_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2642_second _v2643_third)))))))))) (midpointBorrowedDotHasTheExactCycle1Orientation _v1_K
    _v2_ring _v3_dotWidth) (midpointBorrowedDotHasTheExactCycle2Orientation _v1_K _v2_ring _v3_dotWidth))
    (midpointBorrowedDotHasTheExactCycle3Orientation _v1_K _v2_ring _v3_dotWidth))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2644_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2644_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2645_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2646_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2647_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2646_second _v2647_third))))))))) ((fun (_v2648_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2648_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2649_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2650_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2651_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2650_second _v2651_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2652_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2652_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2653_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2654_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2655_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2654_second _v2655_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v2656_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2656_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2657_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2658_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2659_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2658_second _v2659_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2660_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2660_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2661_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2662_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2663_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2662_second _v2663_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2664_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2664_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2665_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2666_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2667_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2666_second _v2667_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v2668_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2668_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2669_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2670_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2671_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2670_second _v2671_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v2672_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2672_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2673_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2674_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2675_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2674_second _v2675_third))))))))) ((fun (_v2676_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2676_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2677_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2678_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2679_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2678_second _v2679_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v2680_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v2680_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotWidth (PSigma.mk _v3_dotWidth (fun (_v2681_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v2682_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (fun (_v2683_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotWidth)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotWidth _v2682_second _v2683_third))))))))) (midpointBorrowedDotHasTheExactCycle4Orientation _v1_K
    _v2_ring _v3_dotWidth) (midpointBorrowedDotHasTheExactCycle5Orientation _v1_K _v2_ring _v3_dotWidth))
    (midpointBorrowedDotHasTheExactCycle6Orientation _v1_K _v2_ring _v3_dotWidth))))

def midpointTheBorrowedTwoDotUsesTheExactPhysicalOrdinalTests (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring ((fun
    (_v3_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v3_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v4_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v5_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v6_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_second
    _v6_third)))))))) ((fun (_v7_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v7_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v8_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v9_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v10_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (MidpointBasis.midpointOrdinalDelta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v10_third)))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring ((fun (_v11_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v11_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v12_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v13_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v14_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_second
    _v14_third)))))))) ((fun (_v15_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v15_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v16_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v17_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v18_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (MidpointBasis.midpointOrdinalDelta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v18_third))))))))) (fun (_v19_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v19_coordinate) (fun (_v20_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    _v20_coordinate) (fun (_v21_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => _v21_coordinate) (fun (_v22_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v23_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v24_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (@Eq.ndrec
    _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third)) (fun (_v25_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (MidpointBasis.midpointOrdinalDelta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third)) _v25_replaceCoordinate)) (xmlSumElim% ((fun
    (_v26_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun (_v27_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (MidpointBasis.midpointOrdinalDelta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third)) _v27_replaceCoordinate))
    (MidpointBasis.midpointDeltaOnEqualOrdinals _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third) _v26_leftCase) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third))
    (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third)) (fun (_v28_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v28_replaceCoordinate (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third))))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third)
    _v26_leftCase))))) ((fun (_v29_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third)) → False) : Prop)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v30_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (MidpointBasis.midpointOrdinalDelta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third)) _v30_replaceCoordinate))
    (MidpointBasis.midpointDeltaOnDifferentOrdinals _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third) _v29_rightCase) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third))
    (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third)) (fun (_v31_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v31_replaceCoordinate (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third))))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third)
    _v29_rightCase))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second
    _v24_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second _v24_third) (fun (_v32_replaceCoordinate : _v1_K) => (@Eq
    _v1_K _v32_replaceCoordinate (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second _v24_third))) rfl (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_third))
    (triplingKroneckerAxesReadTheExactFiniteOrdinals _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_second
    _v24_third)))))))

def midpointEachBorrowedPairFeedsTheActualPhysicalCycle1 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor) ((fun (_v5_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v5_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v6_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v7_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v8_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_second
    _v8_third))))))))) (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor) (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor) ((fun (_v9_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v9_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v10_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v11_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v12_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_second
    _v12_third)))))))) ((fun (_v13_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v13_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v14_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v15_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v16_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (MidpointBasis.midpointOrdinalDelta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))
    (midpointTheBorrowedTwoDotUsesTheExactPhysicalOrdinalTests _v1_K _v2_ring))

def midpointBorrowedPairRestrictionPermutesItsLastTwoAxes (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_left :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_right :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right) _v5_target)) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v5_target)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v5_target)
    (triplingCommutesLastTwoAxisSwapAcrossThePackedProductBack _v1_K _v2_ring _v3_left _v4_right)
    (theActualTriplingRestrictionPermutesItsLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right) _v5_target _v6_restriction))

def midpointBorrowedPairRestrictionPermutesItsFirstTwoAxes (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_left :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_right :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right) _v5_target)) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v5_target)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v5_target)
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductBack _v1_K _v2_ring _v3_left _v4_right)
    (theActualTriplingRestrictionPermutesItsFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right) _v5_target _v6_restriction))

def midpointEachBorrowedPairFeedsTheActualPhysicalCycle4 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v5_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v5_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v6_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v7_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v8_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_second
    _v8_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) :=
  (midpointBorrowedPairRestrictionPermutesItsFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_middleSecondPredecessor) ((fun (_v9_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v9_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v10_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v11_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v12_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_second
    _v12_third)))))))) (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor) (midpointEachBorrowedPairFeedsTheActualPhysicalCycle1 _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))

def midpointEachBorrowedPairFeedsTheActualPhysicalCycle2 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v5_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v5_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v6_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v7_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v8_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_second
    _v8_third))))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))) :=
  (midpointBorrowedPairRestrictionPermutesItsLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)) (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring ((fun (_v9_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v9_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v10_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v11_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v12_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_second
    _v12_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)) (midpointEachBorrowedPairFeedsTheActualPhysicalCycle4 _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))

def midpointEachBorrowedPairFeedsTheActualPhysicalCycle5 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v5_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v5_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v6_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v7_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v8_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_second
    _v8_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) :=
  (midpointBorrowedPairRestrictionPermutesItsLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_middleSecondPredecessor) ((fun (_v9_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v9_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v10_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v11_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v12_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_second
    _v12_third)))))))) (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor) (midpointEachBorrowedPairFeedsTheActualPhysicalCycle1 _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))

def midpointEachBorrowedPairFeedsTheActualPhysicalCycle3 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v5_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) => _v5_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v6_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v7_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v8_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_second
    _v8_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))) :=
  (midpointBorrowedPairRestrictionPermutesItsFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)) (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring ((fun (_v9_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v9_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v10_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v11_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v12_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_second
    _v12_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)) (midpointEachBorrowedPairFeedsTheActualPhysicalCycle5 _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))

def midpointEachBorrowedPairFeedsTheActualPhysicalCycle6 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v5_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v5_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v6_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v7_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v8_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_second
    _v8_third)))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K _v2_ring
    _v3_firstPredecessor _v4_middleSecondPredecessor))))) :=
  (midpointBorrowedPairRestrictionPermutesItsFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    ((fun (_v9_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v9_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v10_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v11_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v12_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_second
    _v12_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (MidpointBasis.midpointTwoLaneConvolutionSource _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))
    (midpointEachBorrowedPairFeedsTheActualPhysicalCycle2 _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))

def midpointPhysicalInputKeepsTheExactBalancedCycle1 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor) (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor) (packedBalancedFirstCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v5_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))) => _v5_index) (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))) => _v6_index) (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))) => _v7_index) (fun (_v8_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))) => (fun (_v9_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))) => (fun (_v10_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))) => rfl))))

def midpointPhysicalInputKeepsTheExactBalancedCycle2 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor) (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) (fun (_v5_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => _v5_index) (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => _v6_index) (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => _v7_index) (fun (_v8_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => (fun (_v9_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => (fun (_v10_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => rfl))))

def midpointPhysicalInputKeepsTheExactBalancedCycle3 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor) (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) (fun (_v5_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => _v5_index) (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => _v6_index) (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => _v7_index) (fun (_v8_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => (fun (_v9_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => (fun (_v10_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))))) => rfl))))

opaque thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (_v1_sourceWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_targetWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v3_widthsEqual : (_v1_sourceWidth = _v2_targetWidth)) (_v4_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_sourceWidth)) : (PSigma (fun (_v5_newCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_targetWidth)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_targetWidth _v5_newCoordinate) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_sourceWidth _v4_coordinate)))) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_targetWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_sourceWidth _v4_coordinate) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_sourceWidth (fun (_v6_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_sourceWidth
    _v4_coordinate)) _v6_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_sourceWidth
    _v4_coordinate) _v2_targetWidth _v3_widthsEqual))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value _v2_targetWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_sourceWidth _v4_coordinate) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_sourceWidth (fun (_v7_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_sourceWidth
    _v4_coordinate)) _v7_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_sourceWidth
    _v4_coordinate) _v2_targetWidth _v3_widthsEqual)))

def midpointPhysicalInputKeepsTheExactBalancedCycle4 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor) (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)) (fun (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => _v5_index) (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => _v6_index) (fun (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v7_index))) (fun
    (_v9_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => (fun (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => (fun (_v11_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v9_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v10_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v11_third)) (fun
    (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)) _v9_first _v10_second _v11_third) _v12_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v10_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v9_first)) (fun
    (_v13_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v10_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v9_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v11_third))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v13_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v11_third)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v9_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v10_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v10_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v9_first))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor) ((fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => _v14_index) _v9_first) ((fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => _v15_index) _v10_second) ((fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v17_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v16_index)))
    _v11_third)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v11_third) (fun (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v9_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v10_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v11_third))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v9_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v10_second)) _v18_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) ((fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v20_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v19_index)))
    _v11_third)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) ((fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v22_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v21_index)))
    _v11_third)) (fun (_v23_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v23_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) ((fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v25_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v24_index)))
    _v11_third)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v11_third) (PSigma.snd (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v26_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v11_third)))))))))

def midpointPhysicalInputKeepsTheExactBalancedCycle5 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor) (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)) (fun (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => _v5_index) (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v7_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v6_index))) (fun
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => _v8_index) (fun (_v9_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v11_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v9_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v10_second)) (fun
    (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)) _v9_first _v10_second _v11_third) _v12_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v9_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v11_third)) (fun
    (_v13_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v9_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v11_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v10_second))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v13_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v10_second)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v11_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v9_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v9_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v11_third))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor) ((fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => _v14_index) _v9_first) ((fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v16_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v15_index)))
    _v10_second) ((fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => _v17_index) _v11_third))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v10_second) (fun
    (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v11_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v9_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v10_second))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))) _v11_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v9_first)) _v18_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) ((fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v20_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v19_index)))
    _v10_second)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) ((fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v22_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v21_index)))
    _v10_second)) (fun (_v23_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v23_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) ((fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) => (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v25_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v24_index)))
    _v10_second)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))) _v10_second) (PSigma.snd (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v26_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v10_second)))))))))

def midpointPhysicalInputKeepsTheExactBalancedCycle6 (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor) (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor)))) (fun (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))))) => (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v6_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v5_index))) (fun
    (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))))) => _v7_index) (fun (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))))) => _v8_index) (fun (_v9_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))))) => (fun (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))))) => (fun (_v11_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) _v10_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) _v11_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) _v9_first)) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor)))) _v9_first _v10_second _v11_third) _v12_replaceCoordinate))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) _v11_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) _v10_second)) (fun (_v13_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) _v11_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) _v10_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) _v9_first))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v13_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) _v9_first)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) _v10_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) _v11_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) _v11_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) _v10_second))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor) ((fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor) (fun (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v14_index)))
    _v9_first) ((fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))))) => _v16_index) _v10_second) ((fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))))) => _v17_index) _v11_third)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) _v9_first) (fun (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) _v10_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) _v11_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) _v9_first))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) _v10_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) _v11_third)) _v18_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) ((fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor) (fun (_v20_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v19_index)))
    _v9_first)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) ((fun (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))))) => (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v22_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v22_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v21_index)))
    _v9_first)) (fun (_v23_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v23_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_middleSecondPredecessor
    _v3_firstPredecessor)) ((fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))))) => (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor) (fun (_v25_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v24_index)))
    _v9_first)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_middleSecondPredecessor))))) _v9_first) (PSigma.snd (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_middleSecondPredecessor _v3_firstPredecessor)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor) (fun (_v26_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_middleSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_middleSecondPredecessor)) _v9_first)))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
