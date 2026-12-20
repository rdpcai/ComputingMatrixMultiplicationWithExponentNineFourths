import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank

def convolutionWidth (_v1_inputPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_inputPredecessor _v1_inputPredecessor))

def convolutionDegreeCoefficient (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_outputDegree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : _v1_F :=
  (xmlSumElim% ((fun (_v5_equalDegree : (_v3_degree = _v4_outputDegree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring))) ((fun (_v6_differentDegree : (((_v3_degree = _v4_outputDegree) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_degree _v4_outputDegree)))

def diagonalConvolution (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_inputPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor))) :=
  (fun (_v4_leftDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) => (fun (_v5_rightDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))) => (fun (_v6_outputDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor))) => (convolutionDegreeCoefficient
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v4_leftDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v5_rightDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (convolutionWidth
    _v3_inputPredecessor) _v6_outputDegree)))))

abbrev ConvolutionPowerRecovery (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_inputPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (convolutionWidth _v3_inputPredecessor))) (_v5_recoveryWeights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (convolutionWidth _v3_inputPredecessor)) (convolutionWidth _v3_inputPredecessor))) : Prop :=
  ((∀ (_v6_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v6_degree (convolutionWidth _v3_inputPredecessor)) → ((∀ (_v7_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (convolutionWidth _v3_inputPredecessor))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (convolutionWidth _v3_inputPredecessor) (fun (_v8_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth
    _v3_inputPredecessor))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_recoveryWeights _v7_output
    _v8_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v8_node) _v6_degree)))) =
    (convolutionDegreeCoefficient _v1_F _v2_ring _v6_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (convolutionWidth _v3_inputPredecessor) _v7_output)))) : Prop)) : Prop)) : Prop)

def diagonalConvolutionDecomposition (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_inputPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (convolutionWidth _v3_inputPredecessor))) (_v5_recoveryWeights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (convolutionWidth _v3_inputPredecessor)) (convolutionWidth _v3_inputPredecessor))) (_v6_recovery : (ConvolutionPowerRecovery
    _v1_F _v2_ring _v3_inputPredecessor _v4_nodes _v5_recoveryWeights)) :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor)) _v2_ring
    (diagonalConvolution _v1_F _v2_ring _v3_inputPredecessor) (convolutionWidth _v3_inputPredecessor)) :=
  (PSigma.mk (fun (_v7_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor))) => (fun
    (_v8_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v7_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v8_input)))) (PSigma.mk (fun (_v9_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (convolutionWidth _v3_inputPredecessor))) => (fun (_v10_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v9_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v10_input)))) (PSigma.mk (fun (_v11_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (convolutionWidth _v3_inputPredecessor))) => (fun (_v12_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (convolutionWidth _v3_inputPredecessor))) => (_v5_recoveryWeights _v12_output _v11_node))) (fun (_v13_leftInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) => (fun (_v14_rightInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))) => (fun (_v15_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (convolutionWidth _v3_inputPredecessor) (fun (_v16_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_recoveryWeights _v15_output _v16_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))))) (fun (_v17_endpoint : _v1_F) => (@Eq _v1_F ((diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor) _v13_leftInput _v14_rightInput _v15_output) _v17_endpoint)) (@Eq.ndrec _v1_F ((diagonalConvolution _v1_F
    _v2_ring _v3_inputPredecessor) _v13_leftInput _v14_rightInput _v15_output) (fun (_v18_endpoint : _v1_F) => (@Eq _v1_F
    ((diagonalConvolution _v1_F _v2_ring _v3_inputPredecessor) _v13_leftInput _v14_rightInput _v15_output) _v18_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (convolutionWidth _v3_inputPredecessor) (fun (_v19_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_recoveryWeights _v15_output _v19_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v19_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (convolutionWidth _v3_inputPredecessor) (fun (_v20_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (convolutionWidth _v3_inputPredecessor))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (_v5_recoveryWeights _v15_output _v20_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v20_node) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))))) (fun (_v21_endpoint : _v1_F) => (@Eq _v1_F _v21_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (convolutionWidth _v3_inputPredecessor) (fun (_v22_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_recoveryWeights _v15_output _v22_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v22_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))))))) rfl ((diagonalConvolution _v1_F _v2_ring _v3_inputPredecessor) _v13_leftInput
    _v14_rightInput _v15_output) (_v6_recovery (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v13_leftInput) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v14_rightInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v13_leftInput) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v14_rightInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_inputPredecessor _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput) _v3_inputPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput) _v3_inputPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v13_leftInput) _v3_inputPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v14_rightInput) _v3_inputPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))) _v15_output))) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor)) _v2_ring (convolutionWidth
    _v3_inputPredecessor) (fun (_v23_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth
    _v3_inputPredecessor))) => (fun (_v24_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v23_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v24_input)))) (fun (_v25_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth
    _v3_inputPredecessor))) => (fun (_v26_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v25_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v26_input)))) (fun (_v27_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth
    _v3_inputPredecessor))) => (fun (_v28_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth
    _v3_inputPredecessor))) => (_v5_recoveryWeights _v28_output _v27_node)))) _v13_leftInput _v14_rightInput _v15_output)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (convolutionWidth _v3_inputPredecessor) (fun
    (_v29_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_recoveryWeights _v15_output _v29_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v29_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput))))) (fun (_v30_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (convolutionWidth _v3_inputPredecessor))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_nodes _v30_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v30_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput))) (_v5_recoveryWeights _v15_output _v30_node))) (fun (_v31_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (convolutionWidth _v3_inputPredecessor))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_recoveryWeights _v15_output _v31_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_nodes _v31_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v31_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))) (fun (_v32_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_recoveryWeights _v15_output _v31_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v31_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))) _v32_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_recoveryWeights _v15_output _v31_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v31_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))) (fun (_v33_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_recoveryWeights _v15_output _v31_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v31_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))) _v33_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_recoveryWeights _v15_output _v31_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v31_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v13_leftInput)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v31_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    (_v4_nodes _v31_node) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput))) (fun (_v34_value : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_recoveryWeights _v15_output _v31_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v31_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (_v5_recoveryWeights _v15_output _v31_node) _v34_value))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v31_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v13_leftInput)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v31_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_add _v1_F _v2_ring (_v4_nodes
    _v31_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v13_leftInput) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v14_rightInput))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v31_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v13_leftInput)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v31_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput))) (_v5_recoveryWeights _v15_output _v31_node))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (_v5_recoveryWeights _v15_output _v31_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_nodes _v31_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor) _v13_leftInput))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v31_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor) _v14_rightInput))))))))))))))

end rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank

end
