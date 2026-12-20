import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DiagonalConvolutionPower
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction

def lagrangeInverseFactorsFromUnits (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v7_unitDifferences : (∀ (_v5_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), (∀ (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((((_v5_first = _v6_second) → False) : Prop) →
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v6_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v5_first)))))))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)
    _v3_length) :=
  (fun (_v8_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun (_v9_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumElim% ((fun (_v10_equal : (_v9_other = _v8_selected))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v11_different : (((_v9_other = _v8_selected)
    → False) : Prop)) => (PSigma.fst (_v7_unitDifferences _v9_other _v8_selected _v11_different))))
    ((rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.finiteCoordinateDecision _v3_length _v9_other
    _v8_selected)))))

def raisePolynomialConstant (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_bump : _v1_F) (_v5_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree)) :=
  (fun (_v6_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) => (rdpc.MatrixMultiplicationExponent.FiniteData.dependentCons _v3_degree (fun (_v7_constantIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_bump (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree))) (fun (_v8_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v8_tailIndex))) _v6_coordinate))

def multiplyMonicCoefficients (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_anchor : _v1_F) (_v5_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v7_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_length)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_length)))) (fun (_v8_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v9_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.FiniteData.dependentCons
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v10_constantIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (fun (_v11_emptyIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim _v1_F
    _v11_emptyIndex)) _v9_coordinate))) (fun (_v12_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v14_induction : (∀ (_v13_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v12_length)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_length)))) => (fun (_v15_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_length))) => (fun (_v16_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_length)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.dependentCons (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_length) (fun (_v17_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_length))))
    => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v15_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_length)))) (raisePolynomialConstant _v1_F _v2_ring _v12_length
    (_v15_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_length)) (_v14_induction (fun (_v18_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_length)) => (_v15_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_length _v18_tailIndex))))) _v16_coordinate))))) _v3_length)
    _v5_coefficients)

def multiplyLinearCoefficients (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_anchor : _v1_F) (_v5_inverseFactor : _v1_F)
    (_v6_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))
    :=
  (fun (_v7_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v6_coefficients) _v7_degree)))

def linearProductCoefficients (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v5_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v7_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_length)), (∀ (_v8_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_length)), (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_length))))) (fun (_v9_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun
    (_v10_inverseFactors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v11_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.FiniteData.dependentCons
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v12_constantIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (fun (_v13_emptyIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim _v1_F
    _v13_emptyIndex)) _v11_coordinate)))) (fun (_v14_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v17_induction : (∀ (_v15_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v14_length)), (∀
    (_v16_inverseFactors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v14_length)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_length))))) => (fun (_v18_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_length))) => (fun (_v19_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_length))) => (multiplyLinearCoefficients _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_length) (_v18_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_length)) (_v19_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_length)) (_v17_induction (fun (_v20_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_length)) => (_v18_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_length _v20_tailIndex))) (fun (_v21_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_length)) => (_v19_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_length _v21_tailIndex))))))))) _v3_length) _v4_nodes
    _v5_inverseFactors)

def linearProductOutsideCoefficients (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v5_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v6_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v3_length) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v7_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_length)) => (∀ (_v9_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v7_length)), (∀ (_v10_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v7_length)), (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v7_length)))) (fun (_v11_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_length))) => (fun (_v13_inverseFactors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_length))) => (linearProductCoefficients _v1_F _v2_ring _v11_length
    (fun (_v14_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_length)) => (_v12_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_length _v14_tailIndex))) (fun (_v15_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_length)) => (_v13_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_length _v15_tailIndex))))))) (fun (_v16_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v17_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v16_length)) => (fun (_v20_induction : (∀ (_v18_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v16_length)), (∀ (_v19_inverseFactors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v16_length)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v16_length)))) => (fun (_v21_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_length))) => (fun (_v22_inverseFactors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length))) => (multiplyLinearCoefficients _v1_F _v2_ring
    _v16_length (_v21_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_length)) (_v22_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_length)) (_v20_induction (fun (_v23_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_length)) => (_v21_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_length _v23_tailIndex))) (fun (_v24_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_length)) => (_v22_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_length _v24_tailIndex)))))))))) _v3_length _v4_selected)
    _v5_nodes _v6_inverseFactors)

def lagrangeRows (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_length)) (_v5_inverseFactors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length) _v3_length)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)
    _v3_length) :=
  (fun (_v6_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun (_v7_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((linearProductOutsideCoefficients _v1_F _v2_ring _v3_length
    _v7_coordinate _v4_nodes (_v5_inverseFactors _v7_coordinate)) _v6_degree)))

def syntheticDivision (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_anchor : _v1_F) (_v5_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    : (PSigma (fun (_v6_remainder : _v1_F) => (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_degree))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v8_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_length))), (PSigma (fun (_v9_remainder : _v1_F) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v7_length))))) (fun (_v10_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (PSigma.mk (_v10_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v11_emptyIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim _v1_F _v11_emptyIndex)))) (fun (_v12_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_induction : (∀ (_v13_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_degree))), (PSigma (fun (_v14_remainder : _v1_F) => (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v12_degree))))) => (fun (_v16_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_degree))))
    => ((fun (_v18_division : (PSigma (fun (_v17_remainder : _v1_F) => (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v12_degree)))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v16_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst _v18_division))) (fun
    (_v19_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_degree))) => (rdpc.MatrixMultiplicationExponent.FiniteData.dependentCons _v12_degree (fun (_v20_constantIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_degree))) =>
    _v1_F) (PSigma.fst _v18_division) (PSigma.snd _v18_division) _v19_coordinate)))) (_v15_induction (fun (_v21_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_degree))) =>
    (_v16_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_degree) _v21_tailIndex)))))))) _v3_degree) _v5_coefficients)

theorem synthetic_division_reconstruct (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_anchor : _v1_F) (_v5_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (_v6_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) (_v7_sameRemainder : ((PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)) =
    (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)))) (_v9_sameQuotient : ((∀ (_v8_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)), (((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_left)) _v8_coordinate) = ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right))
    _v8_coordinate))) : Prop)) : ((∀ (_v10_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))), ((_v5_left _v10_coordinate) = (_v6_right
    _v10_coordinate))) : Prop) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v11_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v12_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_length))), ((∀ (_v13_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_length))), ((∀ (_v14_sameRemainder : ((PSigma.fst (syntheticDivision _v1_F _v2_ring _v11_length _v4_anchor _v12_left)) =
    (PSigma.fst (syntheticDivision _v1_F _v2_ring _v11_length _v4_anchor _v13_right)))), ((∀ (_v16_sameQuotient : ((∀
    (_v15_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_length)), (((PSigma.snd (syntheticDivision _v1_F
    _v2_ring _v11_length _v4_anchor _v12_left)) _v15_coordinate) = ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v11_length
    _v4_anchor _v13_right)) _v15_coordinate))) : Prop)), ((∀ (_v17_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_length))), ((_v12_left _v17_coordinate) = (_v13_right
    _v17_coordinate))) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) (fun (_v18_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v19_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v20_sameRemainder : ((PSigma.fst (syntheticDivision _v1_F
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v18_left)) = (PSigma.fst (syntheticDivision _v1_F
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v19_right)))) => (fun (_v22_sameQuotient : ((∀
    (_v21_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    (((PSigma.snd (syntheticDivision _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v18_left))
    _v21_coordinate) = ((PSigma.snd (syntheticDivision _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_anchor _v19_right)) _v21_coordinate))) : Prop)) => (fun (_v23_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.FiniteData.dependentCons
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v24_familyCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((_v18_left _v24_familyCoordinate) = (_v19_right
    _v24_familyCoordinate))) _v20_sameRemainder (fun (_v25_emptyCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((_v18_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v25_emptyCoordinate)) = (_v19_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v25_emptyCoordinate))) _v25_emptyCoordinate)) _v23_coordinate))))))
    (fun (_v26_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v33_induction : ((∀ (_v27_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_degree))), ((∀ (_v28_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))), ((∀ (_v29_sameRemainder : ((PSigma.fst
    (syntheticDivision _v1_F _v2_ring _v26_degree _v4_anchor _v27_left)) = (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor _v28_right)))), ((∀ (_v31_sameQuotient : ((∀ (_v30_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_degree)), (((PSigma.snd (syntheticDivision _v1_F _v2_ring _v26_degree
    _v4_anchor _v27_left)) _v30_coordinate) = ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v26_degree _v4_anchor _v28_right))
    _v30_coordinate))) : Prop)), ((∀ (_v32_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))), ((_v27_left _v32_coordinate) = (_v28_right
    _v32_coordinate))) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) => (fun (_v34_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))) => (fun (_v35_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))) => (fun (_v36_sameRemainder : ((PSigma.fst
    (syntheticDivision _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree) _v4_anchor _v34_left)) =
    (PSigma.fst (syntheticDivision _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree) _v4_anchor
    _v35_right)))) => (fun (_v38_sameQuotient : ((∀ (_v37_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))), (((PSigma.snd (syntheticDivision _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree) _v4_anchor _v34_left)) _v37_coordinate) = ((PSigma.snd
    (syntheticDivision _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree) _v4_anchor _v35_right))
    _v37_coordinate))) : Prop)) => (fun (_v39_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.dependentCons (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_degree) (fun (_v40_familyCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))))
    => ((_v34_left _v40_familyCoordinate) = (_v35_right _v40_familyCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_left_cancel _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor (fun (_v41_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v41_tailIndex)))))) (_v34_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) (_v35_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v35_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor (fun (_v42_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v42_tailIndex))))))) (fun (_v43_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F
    _v2_ring _v26_degree _v4_anchor (fun (_v44_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v44_tailIndex)))))) (_v34_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))) _v43_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor (fun (_v45_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v45_tailIndex))))))) (fun (_v46_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F
    _v2_ring _v26_degree _v4_anchor (fun (_v47_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v47_tailIndex)))))) (_v34_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))) _v46_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor (fun (_v48_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v48_tailIndex))))))) (fun (_v49_transported : _v1_F) => (@Eq _v1_F _v49_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor (fun (_v50_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v50_tailIndex))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor (fun (_v51_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v51_tailIndex)))))) (_v34_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_comm _v1_F _v2_ring (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor (fun (_v52_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v52_tailIndex)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v35_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor (fun (_v53_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v53_tailIndex))))))) (@Eq.ndrec _v1_F (PSigma.fst (syntheticDivision _v1_F _v2_ring _v26_degree _v4_anchor (fun
    (_v54_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_degree))) => (_v35_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree) _v54_tailIndex))))) (fun (_v55_transported : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor (fun (_v56_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v56_tailIndex))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v35_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v55_transported)))) _v36_sameRemainder
    (PSigma.fst (syntheticDivision _v1_F _v2_ring _v26_degree _v4_anchor (fun (_v57_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) =>
    (_v34_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_degree) _v57_tailIndex))))) (@Eq.ndrec _v1_F (PSigma.fst (syntheticDivision _v1_F _v2_ring _v26_degree _v4_anchor (fun
    (_v58_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_degree))) => (_v34_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree) _v58_tailIndex))))) (fun (_v59_transported : _v1_F) =>
    (@Eq _v1_F _v59_transported (PSigma.fst (syntheticDivision _v1_F _v2_ring _v26_degree _v4_anchor (fun (_v60_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) =>
    (_v34_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_degree) _v60_tailIndex))))))) rfl (PSigma.fst (syntheticDivision _v1_F _v2_ring _v26_degree _v4_anchor (fun
    (_v61_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_degree))) => (_v35_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree) _v61_tailIndex))))) (_v38_sameQuotient
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision
    _v1_F _v2_ring _v26_degree _v4_anchor (fun (_v62_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v62_tailIndex)))))) (_v35_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_comm _v1_F _v2_ring (_v35_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v26_degree _v4_anchor (fun (_v63_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v63_tailIndex))))))))) (_v33_induction (fun (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v34_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v64_tailIndex))) (fun (_v65_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree))) => (_v35_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_degree)
    _v65_tailIndex))) (_v38_sameQuotient (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_degree)) (fun
    (_v66_tailCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_degree)) => (_v38_sameQuotient
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_degree _v66_tailCoordinate)))) _v39_coordinate))))))))
    _v3_degree) _v5_left _v6_right _v7_sameRemainder _v9_sameQuotient)

theorem bounded_polynomial_horner (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (_v5_point : _v1_F) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v6_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v6_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v6_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v7_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v8_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v8_tailIndex))) _v7_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v7_degree)))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v3_degree (fun (_v9_tailDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => ((fun
    (_v10_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v10_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v10_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v9_tailDegree))))) (fun (_v11_transported
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v12_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v12_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v12_degree))))) _v11_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v13_tailDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => ((fun (_v14_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v14_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v14_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v13_tailDegree))))) (fun (_v15_transported
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v16_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v16_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v16_degree))))) _v15_transported)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_F _v2_ring _v3_degree (fun
    (_v17_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v17_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v17_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v3_degree (fun (_v18_tailDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => ((fun
    (_v19_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v19_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v19_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v18_tailDegree))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (fun (_v20_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v21_tailDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => ((fun (_v22_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v22_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v22_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v21_tailDegree)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v20_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v23_tailDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => ((fun (_v24_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v24_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v24_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v23_tailDegree))))))) rfl
    (_v4_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v4_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v25_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v26_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v26_tailIndex))) _v25_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v25_degree))))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v27_tailDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => ((fun (_v28_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v28_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v28_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v27_tailDegree)))) (fun (_v29_transported
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v3_degree (fun (_v30_tailDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => ((fun
    (_v31_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v31_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v31_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v30_tailDegree)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) _v29_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v32_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v33_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v33_tailIndex))) _v32_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v32_degree)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v34_tailDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point ((fun (_v35_tailDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v35_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v35_tailDegree)))) _v34_tailDegree)))) (fun
    (_v36_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun
    (_v37_tailDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => ((fun (_v38_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v38_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v38_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v37_tailDegree)))) _v36_transported))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v3_degree (fun (_v39_tailDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => ((fun (_v40_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v40_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v40_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v39_tailDegree))) (fun (_v41_tailDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point ((fun (_v42_tailDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v42_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v42_tailDegree)))) _v41_tailDegree))) (fun (_v43_tailDegree
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v4_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v43_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v43_tailDegree))) _v5_point) (fun (_v44_transported :
    _v1_F) => (@Eq _v1_F ((fun (_v45_tailDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => ((fun
    (_v46_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients _v46_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v46_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v45_tailDegree))) _v43_tailDegree)
    _v44_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v43_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v43_tailDegree)) _v5_point)) (fun
    (_v47_transported : _v1_F) => (@Eq _v1_F ((fun (_v48_tailDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_degree)) => ((fun (_v49_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v4_coefficients _v49_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v49_degree)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v48_tailDegree))) _v43_tailDegree)
    _v47_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree
    _v43_tailDegree))) (fun (_v50_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v4_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v43_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree
    _v43_tailDegree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v43_tailDegree)) _v50_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v43_tailDegree)) _v5_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_succ _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v43_tailDegree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v4_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v43_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v43_tailDegree))) _v5_point) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v4_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v43_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v43_tailDegree))) _v5_point) (fun (_v51_transported :
    _v1_F) => (@Eq _v1_F _v51_transported (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v43_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v43_tailDegree))) _v5_point))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v43_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v43_tailDegree)) _v5_point))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v43_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v43_tailDegree)) _v5_point))) ((fun (_v52_tailDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point ((fun (_v53_tailDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v53_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v53_tailDegree)))) _v52_tailDegree))) _v43_tailDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v4_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v43_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v43_tailDegree))) _v5_point))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v54_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v55_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v55_tailIndex))) _v54_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v54_degree)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v56_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v57_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v57_tailIndex))) _v56_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v56_degree)))))) (fun (_v58_transported : _v1_F) => (@Eq
    _v1_F _v58_transported (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v59_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v60_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v60_tailIndex))) _v59_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v59_degree)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v61_tailDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point ((fun (_v62_tailDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v4_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v62_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v62_tailDegree)))) _v61_tailDegree))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring _v3_degree _v5_point (fun (_v63_tailDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v4_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v63_tailDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v63_tailDegree)))))))))

theorem synthetic_division_step_identity (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_head : _v1_F) (_v4_anchor : _v1_F) (_v5_point : _v1_F) (_v6_remainder : _v1_F) (_v7_quotientValue : _v1_F) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v3_head (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) (fun (_v8_transported :
    _v1_F) => (@Eq _v1_F _v8_transported (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue)))) (fun
    (_v9_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) _v9_transported))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) (fun (_v10_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) _v10_transported))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) (fun (_v11_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) _v11_transported))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))))) (fun (_v12_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) _v12_transported))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) (fun (_v13_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) _v13_transported))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))) (fun (_v14_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v3_head (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder))
    _v14_transported))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_assoc _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) (fun (_v15_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head _v15_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))) (fun (_v16_transported :
    _v1_F) => (@Eq _v1_F _v16_transported (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_assoc _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v4_anchor _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder)) (fun (_v17_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v17_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v6_remainder) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v4_anchor (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) _v6_remainder) (fun (_v18_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder))
    _v18_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) _v6_remainder) (fun (_v19_transported :
    _v1_F) => (@Eq _v1_F _v19_transported (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) _v6_remainder))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.right_distrib _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v6_remainder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v6_remainder) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) (fun (_v20_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring _v4_anchor (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v20_transported _v6_remainder))) rfl _v5_point (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v21_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) _v21_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) (fun (_v22_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) _v22_transported))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_left_comm _v1_F _v2_ring _v4_anchor _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) (fun (_v23_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point _v23_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_neg
    _v1_F _v2_ring _v4_anchor))) _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring
    _v5_point)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)) (fun (_v24_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point _v6_remainder) _v24_transported)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) _v7_quotientValue) (fun (_v25_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)) _v25_transported))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v5_point)
    _v7_quotientValue) (fun (_v26_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue)) _v26_transported))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v5_point)
    _v7_quotientValue) (fun (_v27_transported : _v1_F) => (@Eq _v1_F _v27_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v5_point) _v7_quotientValue))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v7_quotientValue))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v5_point
    _v7_quotientValue)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) _v7_quotientValue) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v5_point) (fun
    (_v28_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v5_point)
    _v7_quotientValue) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v28_transported _v7_quotientValue)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v5_point)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point _v6_remainder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue))) (fun
    (_v29_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_head _v29_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue))) (fun
    (_v30_transported : _v1_F) => (@Eq _v1_F _v30_transported (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_point _v6_remainder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_F _v2_ring _v5_point _v6_remainder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v7_quotientValue))))))

theorem synthetic_division_factorization (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_anchor : _v1_F) (_v5_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (_v6_point : _v1_F) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v7_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_coefficients _v7_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v7_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F
    _v2_ring _v3_degree _v4_anchor _v5_coefficients)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v8_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients)) _v8_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v8_degree)))))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v10_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_length))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_length) (fun (_v11_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v10_coefficients _v11_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_length)
    _v11_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F
    _v2_ring _v9_length _v4_anchor _v10_coefficients)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v9_length (fun (_v12_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v9_length _v4_anchor _v10_coefficients)) _v12_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_length _v12_degree))))))))) : Prop)) (fun (_v13_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec _v1_F (_v13_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v14_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v15_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v13_coefficients _v15_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_degree))))) _v14_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v13_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v16_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v17_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v13_coefficients _v17_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v17_degree))))) _v16_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v13_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v18_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v13_coefficients _v19_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v19_degree))))) _v18_transported)) (bounded_polynomial_horner _v1_F
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_coefficients _v6_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v13_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v20_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v13_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v13_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v20_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring _v6_point))) (_v13_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (_v13_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v13_coefficients))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v21_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v13_coefficients)) _v21_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v21_degree))))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst
    (syntheticDivision _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v13_coefficients))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v22_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v13_coefficients)) _v22_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v22_degree))))))) (fun (_v23_transported : _v1_F) => (@Eq _v1_F _v23_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v13_coefficients))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v24_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v13_coefficients)) _v24_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v24_degree))))))))) rfl (_v13_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v13_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (fun (_v25_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst
    (syntheticDivision _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v13_coefficients))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v26_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v13_coefficients)) _v26_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v26_degree))))))) _v25_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v27_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v13_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v13_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v27_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))) (_v13_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (_v13_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun
    (_v28_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v32_induction : ((∀ (_v29_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) (fun (_v30_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v29_coefficients _v30_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v30_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F
    _v2_ring _v28_degree _v4_anchor _v29_coefficients)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v28_degree (fun (_v31_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor _v29_coefficients)) _v31_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v28_degree _v31_degree))))))))) : Prop)) => (fun (_v33_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v34_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v34_tailIndex)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v28_degree
    _v4_anchor (fun (_v35_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v35_tailIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v28_degree (fun (_v36_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v37_tailIndex))))) _v36_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v28_degree _v36_degree))))))))) (fun (_v38_transported : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))
    (fun (_v39_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v33_coefficients _v39_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)) _v39_degree))))) _v38_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v28_degree
    _v4_anchor (fun (_v40_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v40_tailIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v28_degree (fun (_v41_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v42_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v42_tailIndex))))) _v41_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v28_degree _v41_degree))))))))) (fun (_v43_transported : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))
    (fun (_v44_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v33_coefficients _v44_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)) _v44_degree))))) _v43_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) (fun (_v45_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((fun (_v46_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v46_tailIndex))) _v45_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v45_degree))))))) (fun (_v47_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree)) (fun (_v48_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v33_coefficients _v48_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)) _v48_degree))))) _v47_transported))
    (bounded_polynomial_horner _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v33_coefficients _v6_point) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v28_degree
    _v4_anchor (fun (_v49_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v49_tailIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v28_degree (fun (_v50_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v51_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v51_tailIndex))))) _v50_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v28_degree _v50_degree))))))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) (fun (_v52_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((fun (_v53_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v53_tailIndex))) _v52_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v52_degree))))) (fun (_v54_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) (fun (_v55_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v56_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v56_tailIndex))) _v55_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v55_degree))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point _v54_transported)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v28_degree
    _v4_anchor (fun (_v57_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v57_tailIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v28_degree (fun (_v58_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v59_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v59_tailIndex))))) _v58_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v28_degree _v58_degree))))))) (_v32_induction (fun (_v60_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v60_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v4_anchor (PSigma.fst (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v61_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v61_tailIndex)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v28_degree
    _v4_anchor (fun (_v62_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v62_tailIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v28_degree (fun (_v63_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v64_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v64_tailIndex))))) _v63_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v28_degree _v63_degree))))))))) (synthetic_division_step_identity
    _v1_F _v2_ring (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) _v4_anchor _v6_point (PSigma.fst (syntheticDivision
    _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v65_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v65_tailIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v28_degree (fun (_v66_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v67_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v67_tailIndex))))) _v66_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v28_degree _v66_degree)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v4_anchor _v33_coefficients))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) (fun (_v68_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) _v4_anchor _v33_coefficients)) _v68_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) _v68_degree))))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (PSigma.fst (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v69_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v69_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v28_degree (fun (_v70_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v71_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v71_tailIndex))))) _v70_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v28_degree _v70_degree))))))) (fun (_v72_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v4_anchor _v33_coefficients))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v28_degree
    _v4_anchor (fun (_v73_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (_v33_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v73_tailIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v28_degree (fun (_v74_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v75_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v75_tailIndex))))) _v74_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v28_degree _v74_degree)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v4_anchor _v33_coefficients))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v72_transported)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) (fun (_v76_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) _v4_anchor _v33_coefficients)) _v76_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) _v76_degree))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) (fun (_v77_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v4_anchor _v33_coefficients)) _v77_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree)
    _v77_degree))))) (fun (_v78_transported : _v1_F) => (@Eq _v1_F _v78_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) (fun (_v79_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) _v4_anchor _v33_coefficients)) _v79_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) _v79_degree))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst
    (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v80_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v80_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v28_degree (fun (_v81_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v28_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v28_degree _v4_anchor (fun (_v82_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree))) =>
    (_v33_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_degree) _v82_tailIndex))))) _v81_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v28_degree _v81_degree))))))) (bounded_polynomial_horner _v1_F
    _v2_ring _v28_degree (PSigma.snd (syntheticDivision _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v28_degree) _v4_anchor _v33_coefficients)) _v6_point))))))) _v3_degree) _v5_coefficients)

theorem synthetic_division_remainder (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_anchor : _v1_F) (_v5_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    : ((PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v6_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_coefficients _v6_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v6_degree)))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v7_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_coefficients _v7_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v7_degree))))) (fun (_v8_transported : _v1_F) => (@Eq _v1_F _v8_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v9_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_coefficients _v9_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v9_degree))))))) rfl (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_coefficients)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v10_transported :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v11_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_coefficients _v11_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v11_degree))))) _v10_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v12_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients)) _v12_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v12_degree))))))) (fun (_v13_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v14_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_coefficients _v14_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v14_degree))))) _v13_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v4_anchor (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v15_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients)) _v15_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v15_degree))))))) (fun (_v16_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v17_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_coefficients _v17_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v17_degree))))) _v16_transported)) (synthetic_division_factorization _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients
    _v4_anchor) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v3_degree _v4_anchor _v5_coefficients)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v3_degree (fun (_v18_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_coefficients)) _v18_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v18_degree))))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) (fun (_v19_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_coefficients)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v20_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients)) _v20_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v20_degree)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_coefficients)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v19_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v21_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients)) _v21_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v21_degree))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_neg
    _v1_F _v2_ring _v4_anchor))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst
    (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v22_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients)) _v22_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v22_degree)))))) (fun (_v23_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v3_degree _v4_anchor _v5_coefficients)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v3_degree (fun (_v24_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_coefficients)) _v24_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v24_degree)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_coefficients)) _v23_transported))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v3_degree (fun (_v25_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_coefficients)) _v25_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v25_degree)))))))) (PSigma.fst (syntheticDivision _v1_F
    _v2_ring _v3_degree _v4_anchor _v5_coefficients)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring
    (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_coefficients)))))

theorem unit_factor_injective (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_factor : _v1_F) (_v4_unit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F _v2_ring _v3_factor)) (_v5_left
    : _v1_F) (_v6_right : _v1_F) (_v7_equalProducts : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v3_factor _v5_left) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v6_right))) : (_v5_left
    = _v6_right) :=
  (Exists.elim _v4_unit (fun (_v8_inverse : _v1_F) => (fun (_v9_inverseIdentity :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse _v3_factor) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v6_right)) (fun (_v10_transported : _v1_F) =>
    (@Eq _v1_F _v5_left _v10_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v8_inverse (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v5_left)) (fun (_v11_transported :
    _v1_F) => (@Eq _v1_F _v5_left _v11_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v8_inverse (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v5_left)) (fun
    (_v12_transported : _v1_F) => (@Eq _v1_F _v12_transported (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v8_inverse (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v5_left)))) rfl _v5_left
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v5_left) (fun (_v13_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v5_left)) _v13_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v8_inverse _v3_factor) _v5_left) (fun (_v14_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v5_left)) _v14_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v8_inverse _v3_factor) _v5_left) (fun (_v15_transported : _v1_F) => (@Eq _v1_F _v15_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v8_inverse _v3_factor) _v5_left))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v8_inverse (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v5_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v8_inverse _v3_factor _v5_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) _v5_left) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse
    _v3_factor) (fun (_v16_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse _v3_factor) _v5_left)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v16_transported _v5_left))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v9_inverseIdentity)) _v5_left
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring _v5_left)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v6_right)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v5_left) (fun (_v17_transported : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v5_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse _v17_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v6_right) _v7_equalProducts)) _v6_right
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v6_right) (fun (_v18_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v6_right)) _v18_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v8_inverse _v3_factor) _v6_right) (fun (_v19_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v6_right)) _v19_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v8_inverse _v3_factor) _v6_right) (fun (_v20_transported : _v1_F) => (@Eq _v1_F _v20_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v8_inverse _v3_factor) _v6_right))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v8_inverse (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_factor _v6_right))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v8_inverse _v3_factor _v6_right))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) _v6_right) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse
    _v3_factor) (fun (_v21_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v8_inverse _v3_factor) _v6_right)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v21_transported _v6_right))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v9_inverseIdentity)) _v6_right
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring _v6_right))))))

theorem synthetic_division_samples_agree (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_anchor : _v1_F) (_v5_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (_v6_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) (_v7_point : _v1_F) (_v8_unitDifference : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))) (_v11_equalAnchor :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v9_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_left _v9_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v9_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v10_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_right _v10_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v10_degree))))))) (_v14_equalSample : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v12_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_left _v12_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v12_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v13_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_right _v13_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v13_degree))))))) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v15_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)) _v15_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v15_degree))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v16_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)) _v16_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v16_degree)))))) :=
  (unit_factor_injective _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v8_unitDifference
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v17_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)) _v17_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v17_degree)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v18_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)) _v18_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v18_degree)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_left_cancel _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v3_degree _v4_anchor _v5_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v19_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)) _v19_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v19_degree))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v20_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)) _v20_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v20_degree)))))) (@Eq.ndrec _v1_F (PSigma.fst
    (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)) (fun (_v21_transported : _v1_F) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v22_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)) _v22_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v22_degree))))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v21_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v23_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)) _v23_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v23_degree))))))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v24_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v6_right _v24_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v24_degree))))) (fun (_v25_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v26_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)) _v26_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v26_degree))))))) _v25_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v27_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_left _v27_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v27_degree))))) (fun (_v28_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v29_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)) _v29_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v29_degree))))))) _v28_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v30_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_left _v30_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v30_degree))))) (fun (_v31_transported : _v1_F) => (@Eq _v1_F _v31_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v32_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_left _v32_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v32_degree))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst (syntheticDivision
    _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v33_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)) _v33_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v33_degree))))))) (synthetic_division_factorization _v1_F
    _v2_ring _v3_degree _v4_anchor _v5_left _v7_point)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v34_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v6_right _v34_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v34_degree))))) _v14_equalSample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (PSigma.fst
    (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v35_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((PSigma.snd (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)) _v35_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v35_degree))))))) (synthetic_division_factorization _v1_F
    _v2_ring _v3_degree _v4_anchor _v6_right _v7_point)) (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor
    _v5_left)) (@Eq.ndrec _v1_F (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)) (fun
    (_v36_transported : _v1_F) => (@Eq _v1_F _v36_transported (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor
    _v5_left)))) rfl (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v37_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v6_right _v37_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v37_degree))))) (fun (_v38_transported : _v1_F) => (@Eq _v1_F (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_left)) _v38_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v39_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_left _v39_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v39_degree))))) (fun (_v40_transported : _v1_F) => (@Eq _v1_F (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree
    _v4_anchor _v5_left)) _v40_transported)) (synthetic_division_remainder _v1_F _v2_ring _v3_degree _v4_anchor _v5_left)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v41_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v6_right _v41_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v41_degree))))) _v11_equalAnchor) (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)) (@Eq.ndrec
    _v1_F (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)) (fun (_v42_transported : _v1_F) => (@Eq
    _v1_F _v42_transported (PSigma.fst (syntheticDivision _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v43_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v6_right _v43_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_anchor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v43_degree))))) (synthetic_division_remainder _v1_F _v2_ring _v3_degree _v4_anchor _v6_right)))))))

theorem bounded_interpolation_unique (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v7_unitDifferences : ((∀ (_v5_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((∀ (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), (((((_v5_first = _v6_second) → False) : Prop) →
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v4_nodes _v6_second) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v5_first))))) : Prop)) : Prop)) : Prop)) (_v8_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length))
    (_v9_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v13_sameSamples : ((∀ (_v10_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v11_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_left _v11_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v10_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v11_degree))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v12_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v9_right _v12_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v10_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v12_degree))))))) : Prop)) : ((∀
    (_v14_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((_v8_left _v14_coordinate) = (_v9_right
    _v14_coordinate))) : Prop) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v15_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v16_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v15_length)), ((∀ (_v19_unitDifferences : ((∀
    (_v17_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_length)), ((∀ (_v18_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_length)), (((((_v17_first = _v18_second) → False) : Prop) →
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v16_nodes _v18_second) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v16_nodes
    _v17_first))))) : Prop)) : Prop)) : Prop)), ((∀ (_v20_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v15_length)), ((∀ (_v21_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v15_length)), ((∀
    (_v25_sameSamples : ((∀ (_v22_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_length)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v15_length (fun (_v23_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v20_left _v23_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v16_nodes _v22_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v15_length _v23_degree))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v15_length (fun (_v24_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v21_right _v24_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v16_nodes _v22_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v15_length _v24_degree))))))) : Prop)), ((∀ (_v26_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_length)), ((_v20_left _v26_coordinate) = (_v21_right _v26_coordinate)))
    : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) (fun (_v27_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v30_unitDifferences : ((∀ (_v28_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((∀ (_v29_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (((((_v28_first =
    _v29_second) → False) : Prop) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v27_nodes _v29_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes _v28_first))))) : Prop)) : Prop)) : Prop)) =>
    (fun (_v31_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v32_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun
    (_v36_sameSamples : ((∀ (_v33_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v34_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (_v31_left _v34_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v27_nodes _v33_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v34_degree)))))
    = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (fun (_v35_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v32_right _v35_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v27_nodes _v33_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v35_degree))))))) : Prop)) => (fun (_v37_emptyCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((_v31_left _v37_emptyCoordinate) = (_v32_right _v37_emptyCoordinate)) _v37_emptyCoordinate))))))) (fun (_v38_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v50_induction : ((∀ (_v39_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v38_degree)), ((∀ (_v42_unitDifferences : ((∀ (_v40_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_degree)), ((∀ (_v41_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_degree)), (((((_v40_first = _v41_second) → False) : Prop) →
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v39_nodes _v41_second) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v39_nodes
    _v40_first))))) : Prop)) : Prop)) : Prop)), ((∀ (_v43_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v38_degree)), ((∀ (_v44_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v38_degree)), ((∀
    (_v48_sameSamples : ((∀ (_v45_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_degree)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v38_degree (fun (_v46_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v43_left _v46_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v39_nodes _v45_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_degree _v46_degree))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v38_degree (fun (_v47_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v44_right _v47_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v39_nodes _v45_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_degree _v47_degree))))))) : Prop)), ((∀ (_v49_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_degree)), ((_v43_left _v49_coordinate) = (_v44_right _v49_coordinate)))
    : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) => (fun (_v51_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_degree))) => (fun (_v54_unitDifferences : ((∀ (_v52_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree))), ((∀ (_v53_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree))),
    (((((_v52_first = _v53_second) → False) : Prop) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.IsUnit _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v51_nodes _v53_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v51_nodes _v52_first))))) : Prop)) : Prop)) : Prop)) =>
    (fun (_v55_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree))) => (fun (_v56_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_degree))) => (fun (_v60_sameSamples : ((∀ (_v57_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree) (fun (_v58_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v55_left _v58_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v51_nodes _v57_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree)
    _v58_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree) (fun (_v59_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v56_right _v59_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v51_nodes _v57_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree)
    _v59_degree))))))) : Prop)) => (synthetic_division_reconstruct _v1_F _v2_ring _v38_degree (_v51_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) _v55_left _v56_right (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_degree) (fun (_v61_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v56_right _v61_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v51_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree) _v61_degree))))) (fun (_v62_transported : _v1_F) => (@Eq
    _v1_F (PSigma.fst (syntheticDivision _v1_F _v2_ring _v38_degree (_v51_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) _v55_left)) _v62_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_degree) (fun (_v63_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v55_left _v63_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v51_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree) _v63_degree))))) (fun (_v64_transported : _v1_F) => (@Eq
    _v1_F (PSigma.fst (syntheticDivision _v1_F _v2_ring _v38_degree (_v51_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) _v55_left)) _v64_transported))
    (synthetic_division_remainder _v1_F _v2_ring _v38_degree (_v51_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_degree)) _v55_left) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree) (fun (_v65_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v56_right _v65_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v51_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree) _v65_degree))))) (_v60_sameSamples
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree))) (PSigma.fst (syntheticDivision _v1_F _v2_ring
    _v38_degree (_v51_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) _v56_right)) (@Eq.ndrec _v1_F
    (PSigma.fst (syntheticDivision _v1_F _v2_ring _v38_degree (_v51_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_degree)) _v56_right)) (fun (_v66_transported : _v1_F) => (@Eq _v1_F _v66_transported (PSigma.fst (syntheticDivision _v1_F
    _v2_ring _v38_degree (_v51_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) _v56_right)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_degree) (fun (_v67_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v56_right _v67_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v51_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_degree) _v67_degree))))) (synthetic_division_remainder _v1_F
    _v2_ring _v38_degree (_v51_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) _v56_right)))
    (_v50_induction (fun (_v68_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_degree)) => (_v51_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_degree _v68_tailIndex))) (fun (_v69_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_degree)) => (fun (_v70_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_degree)) => (fun (_v71_different : (((_v69_first = _v70_second) →
    False) : Prop)) => (_v54_unitDifferences (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_degree _v69_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_degree _v70_second) (fun (_v72_successorEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_degree _v69_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_degree _v70_second))) => (_v71_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSucc_injective _v38_degree _v69_first _v70_second
    _v72_successorEquality))))))) (PSigma.snd (syntheticDivision _v1_F _v2_ring _v38_degree (_v51_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) _v55_left)) (PSigma.snd (syntheticDivision _v1_F
    _v2_ring _v38_degree (_v51_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) _v56_right)) (fun
    (_v73_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_degree)) => (synthetic_division_samples_agree _v1_F
    _v2_ring _v38_degree (_v51_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) _v55_left _v56_right
    (_v51_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_degree _v73_sample)) (_v54_unitDifferences
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v38_degree _v73_sample) (fun (_v74_zeroEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_degree _v73_sample))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v38_degree _v73_sample _v74_zeroEquality))) (_v60_sameSamples
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_degree)) (_v60_sameSamples
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_degree _v73_sample))))))))))))) _v3_length) _v4_nodes
    _v7_unitDifferences _v8_left _v9_right _v13_sameSamples)

theorem bounded_monomial_evaluation (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_bounded : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v4_degree _v3_length)) (_v6_node : _v1_F) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length
    (fun (_v7_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v8_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v8_degree))) _v7_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v7_degree))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node _v4_degree)) :=
  (Exists.elim ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((∀ (_v10_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v10_degree _v9_index) → (Exists (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_index)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v9_index _v11_index) = _v10_degree)))) : Prop)) : Prop)) (fun (_v12_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_bounded : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v12_degree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim (Exists (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_index) =
    _v12_degree))) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero _v12_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_degree) _v13_bounded))))) (fun (_v15_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v18_induction
    : ((∀ (_v16_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v16_degree _v15_previous) → (Exists (fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v15_previous _v17_index) = _v16_degree)))) : Prop)) : Prop)) => (fun
    (_v19_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v20_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v20_index (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous)) → (Exists (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous)
    _v21_index) = _v20_index)))) : Prop)) (fun (_v22_bounded : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous)))
    => (Exists.intro (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fzero _v15_previous))) (fun (_v23_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v25_induction :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v23_previous (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previous)) → (Exists (fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous)
    _v24_index) = _v23_previous)))) : Prop)) => (fun (_v26_bounded : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v23_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previous))) => (Exists.elim (_v18_induction _v23_previous (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v23_previous) _v15_previous _v26_bounded)) (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (fun (_v28_evidence :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v15_previous _v27_index) = _v23_previous)) => (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v27_index) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v15_previous _v27_index)) (fun (_v29_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v27_index)) _v29_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v15_previous _v27_index)) (fun (_v30_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v15_previous _v27_index)) _v30_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v15_previous _v27_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc _v15_previous _v27_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v23_previous) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v15_previous
    _v27_index) (fun (_v31_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v15_previous _v27_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_value))) rfl _v23_previous _v28_evidence))))))))) _v19_degree))))
    _v3_length) _v4_degree _v5_bounded) (fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun
    (_v33_evidence : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index) = _v4_degree)) => (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index)) (fun (_v34_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v35_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v36_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v36_degree))) _v35_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v35_degree))))) _v34_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))) (fun (_v37_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v38_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v39_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v39_degree))) _v38_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v38_degree))))) _v37_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))) (fun (_v40_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v41_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v42_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v42_degree))) _v41_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v41_degree))))) _v40_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v43_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v44_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v44_degree))) _v43_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v43_degree))))) (fun (_v45_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v46_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v47_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v47_degree))) _v46_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v46_degree))))) _v45_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_single _v1_F _v2_ring _v3_length _v32_index (fun (_v48_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v48_degree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v48_degree)))) (fun (_v49_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun (_v50_different : (((_v49_other = _v32_index) → False)
    : Prop)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v6_node (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))) (fun (_v51_endpoint :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))) _v51_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))) (fun (_v52_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))) _v52_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other)) (fun (_v53_value : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v53_value
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (xmlSumRec% ((fun (_v61_decision : (xmlCoproduct%
    ((_v4_degree = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))) ((((_v4_degree =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other)) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v62_equal : (_v4_degree = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v63_different : (((_v4_degree =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v61_decision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v4_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))) ((fun (_v54_equal : (_v4_degree =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) ((fun (_v55_sameDegree : (_v4_degree = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length
    _v49_other))) => (_v50_different (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v3_length _v49_other
    _v32_index (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_degree (fun (_v56_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other) _v56_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other)
    (fun (_v57_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other)
    _v57_endpoint)) rfl _v4_degree (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_degree (fun (_v58_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v58_endpoint
    _v4_degree)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other) _v55_sameDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index)
    (fun (_v59_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v59_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_length _v32_index))) rfl _v4_degree _v33_evidence))))) _v54_equal)))) ((fun (_v60_different : (((_v4_degree =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other)) → False) : Prop)) => rfl)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v6_node (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v49_other))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index)) (fun (_v64_value : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v4_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v64_value
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (xmlSumRec% ((fun (_v68_decision : (xmlCoproduct%
    ((_v4_degree = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))) ((((_v4_degree =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index)) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v69_equal : (_v4_degree = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v70_different : (((_v4_degree =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v68_decision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v4_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))) ((fun (_v65_equal : (_v4_degree =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))) => rfl)) ((fun (_v66_different : (((_v4_degree
    = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index)) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (_v66_different (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index) (fun (_v67_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v67_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))) rfl _v4_degree _v33_evidence))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v6_node (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node _v4_degree) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index)
    (fun (_v71_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v32_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_node _v71_degree))) rfl _v4_degree _v33_evidence)))))

theorem lagrangeInverseFactorsUnitLaw (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v7_unitDifferences : (∀ (_v5_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), (∀ (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((((_v5_first = _v6_second) → False) : Prop) →
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v6_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v5_first)))))))) : ((∀ (_v8_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((∀ (_v9_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), (((((_v9_coordinate = _v8_selected) → False) : Prop) →
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v4_nodes _v8_selected) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v9_coordinate))) ((lagrangeInverseFactorsFromUnits _v1_F _v2_ring _v3_length _v4_nodes _v7_unitDifferences) _v8_selected
    _v9_coordinate)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) : Prop)) : Prop)) : Prop) :=
  (fun (_v10_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun (_v11_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun (_v12_different : (((_v11_other = _v10_selected) →
    False) : Prop)) => (xmlSumRec% ((fun (_v17_decision : (xmlCoproduct% ((_v11_other = _v10_selected)) ((((_v11_other =
    _v10_selected) → False) : Prop)))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v10_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v11_other))) (xmlSumElim% ((fun (_v18_equal :
    (_v11_other = _v10_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v19_different
    : (((_v11_other = _v10_selected) → False) : Prop)) => (PSigma.fst (_v7_unitDifferences _v11_other _v10_selected
    _v19_different)))) (_v17_decision))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.finiteCoordinateDecision _v3_length _v11_other
    _v10_selected)) ((fun (_v13_equal : (_v11_other = _v10_selected)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v4_nodes _v10_selected) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v11_other))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (_v12_different _v13_equal)))) ((fun (_v14_different :
    (((_v11_other = _v10_selected) → False) : Prop)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst (_v7_unitDifferences _v11_other _v10_selected _v14_different))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v10_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v11_other)))) (fun (_v15_endpoint : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v10_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v11_other))) (PSigma.fst (_v7_unitDifferences
    _v11_other _v10_selected _v14_different))) _v15_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (_v4_nodes _v10_selected) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v11_other))) (PSigma.fst (_v7_unitDifferences _v11_other _v10_selected _v14_different))) (fun (_v16_endpoint : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v4_nodes _v10_selected) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v11_other))) (PSigma.fst (_v7_unitDifferences _v11_other _v10_selected _v14_different))) _v16_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (_v7_unitDifferences _v11_other _v10_selected
    _v14_different)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v10_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v11_other))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v4_nodes _v10_selected) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes
    _v11_other))) (PSigma.fst (_v7_unitDifferences _v11_other _v10_selected _v14_different))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (PSigma.snd (_v7_unitDifferences _v11_other _v10_selected
    _v14_different)))))))))

theorem raise_polynomial_constant_value (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_bump : _v1_F) (_v5_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (_v6_point : _v1_F) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v7_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((raisePolynomialConstant _v1_F _v2_ring _v3_degree
    _v4_bump _v5_coefficients) _v7_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v7_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_bump
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v8_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_coefficients _v8_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v8_degree))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_bump
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v9_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v10_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v10_tailIndex))) _v9_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v9_degree)))))))) (fun (_v11_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v12_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((raisePolynomialConstant _v1_F _v2_ring _v3_degree
    _v4_bump _v5_coefficients) _v12_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v12_degree))))) _v11_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_bump (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v13_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v14_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v14_tailIndex))) _v13_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v13_degree))))))) (fun (_v15_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v16_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((raisePolynomialConstant _v1_F _v2_ring _v3_degree
    _v4_bump _v5_coefficients) _v16_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v16_degree))))) _v15_transported)) (bounded_polynomial_horner _v1_F _v2_ring _v3_degree (raisePolynomialConstant _v1_F
    _v2_ring _v3_degree _v4_bump _v5_coefficients) _v6_point) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    _v4_bump (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v17_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v18_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v18_tailIndex))) _v17_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v17_degree))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_assoc _v1_F _v2_ring _v4_bump (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v19_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v20_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v20_tailIndex))) _v19_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v19_degree))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_bump
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v21_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_coefficients _v21_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v21_degree)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v22_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v23_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v23_tailIndex))) _v22_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v22_degree))))))) (fun (_v24_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_bump
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v25_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v26_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v26_tailIndex))) _v25_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v25_degree))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_bump _v24_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v27_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_coefficients _v27_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v27_degree))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v28_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_coefficients _v28_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v28_degree))))) (fun (_v29_transported : _v1_F) => (@Eq _v1_F _v29_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v30_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v5_coefficients _v30_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v30_degree))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_degree (fun (_v31_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v32_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_degree)) => (_v5_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_degree _v32_tailIndex))) _v31_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_degree _v31_degree))))))) (bounded_polynomial_horner _v1_F _v2_ring
    _v3_degree _v5_coefficients _v6_point))))

theorem multiply_monic_coefficients_value (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_anchor : _v1_F) (_v5_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v6_point : _v1_F) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length) (fun (_v7_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v5_coefficients) _v7_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v7_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v8_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_coefficients _v8_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v8_degree))))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v10_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v9_length)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_length) (fun (_v11_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v9_length _v4_anchor _v10_coefficients) _v11_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_length)
    _v11_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v9_length (fun (_v12_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v10_coefficients _v12_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_length _v12_degree)))))))) : Prop)) (fun (_v13_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (fun (_v14_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v15_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor
    _v13_coefficients) _v15_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_degree))))) _v14_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v16_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v17_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor
    _v13_coefficients) _v17_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v17_degree))))) _v16_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v18_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v13_coefficients) _v19_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v19_degree))))) _v18_transported)) (bounded_polynomial_horner _v1_F
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (multiplyMonicCoefficients _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_anchor _v13_coefficients) _v6_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v20_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) _v20_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring _v6_point)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v21_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v13_coefficients _v21_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v21_degree))))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v22_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v13_coefficients _v22_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v22_degree))))))
    (fun (_v23_transported : _v1_F) => (@Eq _v1_F _v23_transported (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v24_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v13_coefficients _v24_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v24_degree)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))))) (fun
    (_v25_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v29_induction : ((∀ (_v26_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v25_length)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) (fun (_v27_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v25_length
    _v4_anchor _v26_coefficients) _v27_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v27_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v28_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v26_coefficients _v28_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v28_degree)))))))) : Prop)) => (fun (_v30_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_length))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v31_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v32_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v32_tailIndex))) _v31_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v31_degree)))))))) (fun (_v33_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))
    (fun (_v34_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v4_anchor _v30_coefficients) _v34_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)) _v34_degree))))) _v33_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v35_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v36_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v36_tailIndex))) _v35_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v35_degree))))))))) (fun (_v37_transported : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))
    (fun (_v38_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v4_anchor _v30_coefficients) _v38_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)) _v38_degree))))) _v37_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v4_anchor (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v39_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v40_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v40_tailIndex))) _v39_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v39_degree))))))))) (fun (_v41_transported : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))
    (fun (_v42_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v4_anchor _v30_coefficients) _v42_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)) _v42_degree))))) _v41_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v43_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v44_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v44_tailIndex))) _v43_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v43_degree))))))))) (fun (_v45_transported : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))
    (fun (_v46_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v4_anchor _v30_coefficients) _v46_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)) _v46_degree))))) _v45_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) (fun (_v47_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v25_length
    _v4_anchor (fun (_v48_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v48_tailIndex)))) _v47_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v47_degree)))))))) (fun (_v49_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_length)) (fun (_v50_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) _v4_anchor _v30_coefficients) _v50_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)) _v50_degree))))) _v49_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) (fun (_v51_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((raisePolynomialConstant _v1_F _v2_ring _v25_length
    (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (multiplyMonicCoefficients _v1_F
    _v2_ring _v25_length _v4_anchor (fun (_v52_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) =>
    (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v52_tailIndex))))) _v51_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v51_degree))))))) (fun (_v53_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_length)) (fun (_v54_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) _v4_anchor _v30_coefficients) _v54_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)) _v54_degree))))) _v53_transported))
    (bounded_polynomial_horner _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    (multiplyMonicCoefficients _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) _v4_anchor
    _v30_coefficients) _v6_point) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) (fun (_v55_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v25_length
    _v4_anchor (fun (_v56_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v56_tailIndex)))) _v55_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v55_degree)))))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) (fun (_v57_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((raisePolynomialConstant _v1_F _v2_ring _v25_length
    (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (multiplyMonicCoefficients _v1_F
    _v2_ring _v25_length _v4_anchor (fun (_v58_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) =>
    (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v58_tailIndex))))) _v57_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v57_degree))))) (fun (_v59_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) (fun (_v60_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((raisePolynomialConstant _v1_F _v2_ring _v25_length
    (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (multiplyMonicCoefficients _v1_F
    _v2_ring _v25_length _v4_anchor (fun (_v61_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) =>
    (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v61_tailIndex))))) _v60_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v60_degree))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point _v59_transported)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) (fun (_v62_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v25_length
    _v4_anchor (fun (_v63_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v63_tailIndex)))) _v62_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v62_degree)))))) (raise_polynomial_constant_value _v1_F _v2_ring _v25_length (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (multiplyMonicCoefficients _v1_F _v2_ring _v25_length
    _v4_anchor (fun (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v64_tailIndex)))) _v6_point)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v65_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v66_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v66_tailIndex))) _v65_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v65_degree))))))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_length) (fun (_v67_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v25_length _v4_anchor (fun (_v68_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v68_tailIndex)))) _v67_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v67_degree))))) (fun (_v69_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) (fun (_v70_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v25_length
    _v4_anchor (fun (_v71_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v71_tailIndex)))) _v70_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v70_degree)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v4_anchor (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) _v69_transported))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v72_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v73_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v73_tailIndex))) _v72_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v72_degree)))))) (_v29_induction (fun (_v74_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v74_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v4_anchor (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v75_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v76_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v76_tailIndex))) _v75_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v75_degree))))))))) (synthetic_division_step_identity
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) _v4_anchor _v6_point (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v25_length (fun (_v77_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v78_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v78_tailIndex))) _v77_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v77_degree)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v79_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v80_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v80_tailIndex))) _v79_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v79_degree))))))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v4_anchor (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (fun
    (_v81_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v4_anchor (_v30_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v82_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v83_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v83_tailIndex))) _v82_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v82_degree)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v81_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v84_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v85_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v85_tailIndex))) _v84_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v84_degree))))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v4_anchor (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v86_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v87_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v87_tailIndex))) _v86_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v86_degree))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v88_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v89_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v89_tailIndex))) _v88_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v88_degree))))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_length) (fun (_v90_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v30_coefficients _v90_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v90_degree)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v91_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v92_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v92_tailIndex))) _v91_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v91_degree))))))) (fun (_v93_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v94_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v95_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v95_tailIndex))) _v94_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v94_degree))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v93_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_length) (fun (_v96_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v30_coefficients _v96_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v96_degree))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length) (fun (_v97_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v30_coefficients _v97_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v97_degree))))) (fun (_v98_transported : _v1_F) => (@Eq _v1_F _v98_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v25_length) (fun (_v99_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v30_coefficients _v99_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_length)
    _v99_degree))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v25_length (fun (_v100_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v101_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_length)) => (_v30_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_length _v101_tailIndex))) _v100_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v25_length _v100_degree))))))) (bounded_polynomial_horner _v1_F
    _v2_ring _v25_length _v30_coefficients _v6_point))))))) _v3_length) _v5_coefficients)

theorem multiply_linear_coefficients_value (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_anchor : _v1_F) (_v5_inverseFactor : _v1_F)
    (_v6_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v7_point : _v1_F) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length) (fun (_v8_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyLinearCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v5_inverseFactor _v6_coefficients)
    _v8_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v8_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v5_inverseFactor)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v9_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v9_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v9_degree))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v10_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v10_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v10_degree)))))) (fun (_v11_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (fun (_v12_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyLinearCoefficients _v1_F _v2_ring _v3_length
    _v4_anchor _v5_inverseFactor _v6_coefficients) _v12_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) _v12_degree))))) _v11_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v13_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v13_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_degree))))))) (fun (_v14_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (fun (_v15_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyLinearCoefficients _v1_F _v2_ring _v3_length
    _v4_anchor _v5_inverseFactor _v6_coefficients) _v15_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) _v15_degree))))) _v14_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length) (fun (_v16_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v6_coefficients) _v16_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v16_degree)))))) (fun (_v17_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (fun (_v18_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyLinearCoefficients _v1_F _v2_ring _v3_length
    _v4_anchor _v5_inverseFactor _v6_coefficients) _v18_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) _v18_degree))))) _v17_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length) (fun (_v19_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v5_inverseFactor ((fun (_v20_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v6_coefficients) _v20_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v20_degree)))) _v19_degree)))) (fun (_v21_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length) (fun (_v22_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyLinearCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v5_inverseFactor _v6_coefficients)
    _v22_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v22_degree))))) _v21_transported)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (fun (_v23_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_inverseFactor ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v6_coefficients) _v23_degree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v23_degree)))) (fun (_v24_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v5_inverseFactor ((fun (_v25_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v6_coefficients) _v25_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v25_degree)))) _v24_degree))) (fun (_v26_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v5_inverseFactor ((multiplyMonicCoefficients _v1_F
    _v2_ring _v3_length _v4_anchor _v6_coefficients) _v26_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) _v26_degree)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length) (fun (_v27_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v6_coefficients) _v27_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v27_degree)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length) (fun (_v28_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v6_coefficients) _v28_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v28_degree)))))) (fun (_v29_transported : _v1_F) => (@Eq _v1_F _v29_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length) (fun (_v30_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v6_coefficients) _v30_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v30_degree)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (fun (_v31_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor ((fun (_v32_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length
    _v4_anchor _v6_coefficients) _v32_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v32_degree)))) _v31_degree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) _v5_inverseFactor (fun (_v33_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length
    _v4_anchor _v6_coefficients) _v33_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v33_degree))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v34_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v34_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v34_degree))))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length) (fun (_v35_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length _v4_anchor _v6_coefficients) _v35_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v35_degree))))) (fun (_v36_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_inverseFactor (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (fun (_v37_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((multiplyMonicCoefficients _v1_F _v2_ring _v3_length
    _v4_anchor _v6_coefficients) _v37_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v37_degree)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor _v36_transported)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v38_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v38_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v38_degree)))))) (multiply_monic_coefficients_value _v1_F
    _v2_ring _v3_length _v4_anchor _v6_coefficients _v7_point))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v39_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v39_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v39_degree)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_inverseFactor (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v40_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v40_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v40_degree)))))) (fun (_v41_transported : _v1_F) => (@Eq
    _v1_F _v41_transported (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v42_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v42_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v42_degree)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v43_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v43_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v43_degree)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v44_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v44_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v44_degree))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v5_inverseFactor)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v45_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v45_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v45_degree)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor))) (fun (_v46_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v5_inverseFactor (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v47_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v47_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v47_degree))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v46_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v48_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v6_coefficients _v48_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v48_degree)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)) _v5_inverseFactor)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring _v5_inverseFactor
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_anchor)))))

theorem linear_product_coefficients_value (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v5_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v6_point : _v1_F) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length) (fun (_v7_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((linearProductCoefficients _v1_F _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v7_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    _v7_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v8_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v8_factorIndex))) (_v5_inverseFactors
    _v8_factorIndex))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v10_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v9_length)), ((∀ (_v11_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v9_length)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_length) (fun (_v12_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductCoefficients _v1_F _v2_ring _v9_length
    _v10_nodes _v11_inverseFactors) _v12_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_length)
    _v12_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v9_length (fun (_v13_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v10_nodes _v13_factorIndex))) (_v11_inverseFactors
    _v13_factorIndex)))))) : Prop)) : Prop)) (fun (_v14_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v15_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v16_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v17_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((linearProductCoefficients _v1_F _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_nodes
    _v15_inverseFactors) _v17_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v17_degree))))) _v16_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v18_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductCoefficients _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_nodes _v15_inverseFactors) _v19_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v19_degree))))) _v18_transported)) (bounded_polynomial_horner _v1_F
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (linearProductCoefficients _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_nodes _v15_inverseFactors) _v6_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v20_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v20_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring _v6_point)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))) (fun (_v21_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v26_induction : ((∀ (_v22_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v21_length)), ((∀ (_v23_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v21_length)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length) (fun (_v24_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductCoefficients _v1_F _v2_ring _v21_length
    _v22_nodes _v23_inverseFactors) _v24_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length)
    _v24_degree))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v21_length (fun (_v25_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v22_nodes _v25_factorIndex))) (_v23_inverseFactors
    _v25_factorIndex)))))) : Prop)) : Prop)) => (fun (_v27_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))) => (fun (_v28_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v21_length))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length)))) (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v21_length (fun (_v29_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((fun (_v30_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v30_tailIndex))) _v29_factorIndex))) ((fun
    (_v31_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v31_tailIndex))) _v29_factorIndex))))) (fun
    (_v32_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))
    (fun (_v33_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((linearProductCoefficients _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length)
    _v27_nodes _v28_inverseFactors) _v33_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length)) _v33_degree))))) _v32_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length)))) (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length) (fun (_v34_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductCoefficients _v1_F _v2_ring _v21_length
    (fun (_v35_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v35_tailIndex))) (fun (_v36_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v36_tailIndex)))) _v34_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length)
    _v34_degree)))))) (fun (_v37_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v21_length)) (fun (_v38_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductCoefficients _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length) _v27_nodes _v28_inverseFactors) _v38_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length)) _v38_degree))))) _v37_transported))
    (multiply_linear_coefficients_value _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length)
    (_v27_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length)) (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length)) (linearProductCoefficients _v1_F _v2_ring _v21_length
    (fun (_v39_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v39_tailIndex))) (fun (_v40_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v40_tailIndex)))) _v6_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length)))) (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v21_length (fun (_v41_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((fun (_v42_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v42_tailIndex))) _v41_factorIndex))) ((fun
    (_v43_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v43_tailIndex))) _v41_factorIndex))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v21_length) (fun (_v44_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((linearProductCoefficients _v1_F _v2_ring _v21_length (fun (_v45_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v45_tailIndex))) (fun (_v46_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v46_tailIndex)))) _v44_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length)
    _v44_degree))))) (fun (_v47_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length)))) (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length) (fun (_v48_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductCoefficients _v1_F _v2_ring _v21_length
    (fun (_v49_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v49_tailIndex))) (fun (_v50_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v50_tailIndex)))) _v48_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length)
    _v48_degree)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length)))) (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length))) _v47_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v21_length (fun (_v51_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((fun (_v52_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v52_tailIndex))) _v51_factorIndex))) ((fun
    (_v53_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v53_tailIndex))) _v51_factorIndex)))) (_v26_induction
    (fun (_v54_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v54_tailIndex))) (fun (_v55_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v55_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v21_length) (fun (_v56_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes _v56_factorIndex))) (_v28_inverseFactors
    _v56_factorIndex)))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length) (fun (_v57_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes _v57_factorIndex)))
    (_v28_inverseFactors _v57_factorIndex)))) (fun (_v58_transported : _v1_F) => (@Eq _v1_F _v58_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v21_length) (fun (_v59_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes _v59_factorIndex))) (_v28_inverseFactors
    _v59_factorIndex)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length)))) (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_length))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v21_length (fun (_v60_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((fun (_v61_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v27_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v61_tailIndex))) _v60_factorIndex))) ((fun
    (_v62_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_length)) => (_v28_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_length _v62_tailIndex))) _v60_factorIndex)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_succ _v1_F _v2_ring _v21_length (fun (_v63_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v27_nodes _v63_factorIndex)))
    (_v28_inverseFactors _v63_factorIndex)))))))))) _v3_length) _v4_nodes _v5_inverseFactors)

def omitted_coordinate_factor (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_length)) (_v6_value : _v1_F) : _v1_F :=
  (xmlSumElim% ((fun (_v7_equalCoordinate : (_v5_index = _v4_selected)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring))) ((fun (_v8_differentCoordinate : (((_v5_index = _v4_selected) → False) : Prop)) => _v6_value))
    ((rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.finiteCoordinateDecision _v3_length _v5_index
    _v4_selected)))

theorem omitted_coordinate_factor_different (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_length)) (_v6_value : _v1_F) (_v7_inequality : (((_v5_index = _v4_selected) → False) : Prop)) :
    ((omitted_coordinate_factor _v1_F _v2_ring _v3_length _v4_selected _v5_index _v6_value) = _v6_value) :=
  (xmlSumRec% ((fun (_v10_decision : (xmlCoproduct% ((_v5_index = _v4_selected)) ((((_v5_index = _v4_selected) → False) : Prop))))
    => ((xmlSumElim% ((fun (_v11_equalCoordinate : (_v5_index = _v4_selected)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v12_differentCoordinate : (((_v5_index =
    _v4_selected) → False) : Prop)) => _v6_value)) (_v10_decision)) = _v6_value)))
    ((rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.finiteCoordinateDecision _v3_length _v5_index
    _v4_selected)) ((fun (_v8_sameCoordinate : (_v5_index = _v4_selected)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) = _v6_value) (_v7_inequality _v8_sameCoordinate))))
    ((fun (_v9_differentCoordinate : (((_v5_index = _v4_selected) → False) : Prop)) => rfl)))

theorem omitted_coordinate_factor_equal (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_length)) (_v6_value : _v1_F) (_v7_equality : (_v5_index = _v4_selected)) : ((omitted_coordinate_factor _v1_F _v2_ring
    _v3_length _v4_selected _v5_index _v6_value) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) :=
  (xmlSumRec% ((fun (_v10_decision : (xmlCoproduct% ((_v5_index = _v4_selected)) ((((_v5_index = _v4_selected) → False) : Prop))))
    => ((xmlSumElim% ((fun (_v11_equalCoordinate : (_v5_index = _v4_selected)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v12_differentCoordinate : (((_v5_index =
    _v4_selected) → False) : Prop)) => _v6_value)) (_v10_decision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) ((rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.finiteCoordinateDecision _v3_length
    _v5_index _v4_selected)) ((fun (_v8_sameCoordinate : (_v5_index = _v4_selected)) => rfl)) ((fun (_v9_differentCoordinate :
    (((_v5_index = _v4_selected) → False) : Prop)) => (@False.elim (_v6_value =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (_v9_differentCoordinate _v7_equality)))))

theorem omitted_coordinate_factor_successor (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_length)) (_v6_value : _v1_F) : ((omitted_coordinate_factor _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_length _v4_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v5_index) _v6_value) =
    (omitted_coordinate_factor _v1_F _v2_ring _v3_length _v4_selected _v5_index _v6_value)) :=
  (xmlSumElim% ((fun (_v7_sameCoordinate : (_v5_index = _v4_selected)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (fun (_v8_transported : _v1_F) => (@Eq _v1_F
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v5_index) _v6_value) _v8_transported))
    (omitted_coordinate_factor_equal _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v5_index) _v6_value (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length) _v5_index (fun (_v9_transported :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_length _v5_index) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v9_transported))) rfl _v4_selected
    _v7_sameCoordinate)) (omitted_coordinate_factor _v1_F _v2_ring _v3_length _v4_selected _v5_index _v6_value) (@Eq.ndrec _v1_F
    (omitted_coordinate_factor _v1_F _v2_ring _v3_length _v4_selected _v5_index _v6_value) (fun (_v10_transported : _v1_F) => (@Eq
    _v1_F _v10_transported (omitted_coordinate_factor _v1_F _v2_ring _v3_length _v4_selected _v5_index _v6_value))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (omitted_coordinate_factor_equal _v1_F _v2_ring
    _v3_length _v4_selected _v5_index _v6_value _v7_sameCoordinate))))) ((fun (_v11_differentCoordinate : (((_v5_index =
    _v4_selected) → False) : Prop)) => (@Eq.ndrec _v1_F _v6_value (fun (_v12_transported : _v1_F) => (@Eq _v1_F
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v5_index) _v6_value) _v12_transported))
    (omitted_coordinate_factor_different _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v5_index) _v6_value (fun (_v13_successorEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v5_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected))) => (_v11_differentCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSucc_injective _v3_length _v5_index _v4_selected _v13_successorEquality))))
    (omitted_coordinate_factor _v1_F _v2_ring _v3_length _v4_selected _v5_index _v6_value) (@Eq.ndrec _v1_F
    (omitted_coordinate_factor _v1_F _v2_ring _v3_length _v4_selected _v5_index _v6_value) (fun (_v14_transported : _v1_F) => (@Eq
    _v1_F _v14_transported (omitted_coordinate_factor _v1_F _v2_ring _v3_length _v4_selected _v5_index _v6_value))) rfl _v6_value
    (omitted_coordinate_factor_different _v1_F _v2_ring _v3_length _v4_selected _v5_index _v6_value _v11_differentCoordinate)))))
    ((rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.finiteCoordinateDecision _v3_length _v5_index
    _v4_selected)))

theorem omit_product_fsucc (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v5_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)))
    : ((rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_length _v4_selected) _v5_values) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring _v3_length
    _v4_selected (fun (_v6_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v6_tailIndex)))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v7_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length))) => (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected) _v8_index (_v5_values _v8_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v7_tailIndex))))) (fun (_v9_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_length _v4_selected) _v5_values) _v9_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v10_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length))) => (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected) _v11_index (_v5_values _v11_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v10_tailIndex))))) (fun (_v12_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_length _v4_selected) _v5_values) _v12_transported)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_succ _v1_F
    _v2_ring _v3_length (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (omitted_coordinate_factor _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_length _v4_selected) _v13_index (_v5_values _v13_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v14_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected) _v15_index (_v5_values _v15_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v14_tailIndex))))) (@Eq.ndrec _v1_F
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length))) (fun (_v16_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (omitted_coordinate_factor _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_length _v4_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v17_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun
    (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length))) => (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected) _v18_index (_v5_values _v18_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v17_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v16_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v19_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected) _v20_index (_v5_values _v20_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v19_tailIndex))))))) rfl (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length)) (omitted_coordinate_factor_different _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_length _v4_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length)) (fun (_v21_zeroIsSuccessor :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_length _v4_selected))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v3_length _v4_selected
    _v21_zeroIsSuccessor))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring _v3_length
    _v4_selected (fun (_v22_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v22_tailIndex))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v23_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected) _v24_index (_v5_values _v24_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v23_tailIndex)))) (fun (_v25_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v26_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun
    (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length))) => (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected) _v27_index (_v5_values _v27_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v26_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length)) _v25_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring _v3_length
    _v4_selected (fun (_v28_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v28_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_F _v2_ring _v3_length (fun (_v29_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v4_selected) _v30_index (_v5_values _v30_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v29_tailIndex))) (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (omitted_coordinate_factor _v1_F _v2_ring _v3_length
    _v4_selected _v31_tailIndex (_v5_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v31_tailIndex))))
    (fun (_v32_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (omitted_coordinate_factor_successor
    _v1_F _v2_ring _v3_length _v4_selected _v32_tailIndex (_v5_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v3_length _v32_tailIndex)))))))

theorem omit_product_fzero (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)))
    : ((rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_length) _v4_values) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v5_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v5_tailIndex))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v6_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v6_tailIndex))))) (fun (_v7_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_length) _v4_values) _v7_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v8_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length))) => (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) _v9_index (_v4_values _v9_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v8_tailIndex))))) (fun (_v10_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_length) _v4_values) _v10_transported)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_length) (_v4_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v11_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) _v12_index (_v4_values _v12_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v11_tailIndex))))) (fun (_v13_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_length) _v4_values) _v13_transported)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_succ _v1_F _v2_ring
    _v3_length (fun (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (omitted_coordinate_factor _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_length) _v14_index (_v4_values _v14_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v15_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun
    (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length))) => (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) _v16_index (_v4_values _v16_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v15_tailIndex))))) (@Eq.ndrec _v1_F
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_length) (_v4_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length))) (fun (_v17_transported : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (omitted_coordinate_factor _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v18_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun
    (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_length))) => (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) _v19_index (_v4_values _v19_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v18_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v17_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v20_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) _v21_index (_v4_values _v21_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v20_tailIndex))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (omitted_coordinate_factor_equal _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length)) rfl)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v22_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v22_tailIndex))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v23_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) _v24_index (_v4_values _v24_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v23_tailIndex)))) (fun (_v25_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v26_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) _v27_index (_v4_values _v27_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v26_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) _v25_transported))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun
    (_v28_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v28_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_F _v2_ring _v3_length (fun (_v29_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) =>
    (omitted_coordinate_factor _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) _v30_index (_v4_values _v30_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v29_tailIndex))) (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v31_tailIndex))) (fun (_v32_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (omitted_coordinate_factor_different _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v32_tailIndex) (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v32_tailIndex)) (fun (_v33_successorIsZero :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v32_tailIndex) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v3_length _v32_tailIndex (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v32_tailIndex) (fun (_v34_transported :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_length))
    _v34_transported (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v32_tailIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_length) _v33_successorIsZero))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_length (fun (_v35_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v35_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_length (fun (_v36_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v4_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_length _v36_tailIndex))))))

theorem linear_product_outside_coefficients_value (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_length)) (_v5_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v6_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v7_point : _v1_F) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v8_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((linearProductOutsideCoefficients _v1_F _v2_ring _v3_length _v4_selected _v5_nodes _v6_inverseFactors) _v8_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v8_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring _v3_length
    _v4_selected (fun (_v9_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v5_nodes _v9_factorIndex)))
    (_v6_inverseFactors _v9_factorIndex))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v10_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_length)) => ((∀ (_v12_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v10_length)), ((∀ (_v13_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v10_length)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v10_length (fun (_v14_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductOutsideCoefficients _v1_F _v2_ring
    _v10_length _v11_index _v12_nodes _v13_inverseFactors) _v14_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_length _v14_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring _v10_length
    _v11_index (fun (_v15_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v12_nodes _v15_factorIndex)))
    (_v13_inverseFactors _v15_factorIndex)))))) : Prop)) : Prop)) (fun (_v16_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v17_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length))) => (fun (_v18_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_length))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v16_length (fun
    (_v19_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((fun (_v20_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_length)) => (_v17_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_length _v20_tailIndex))) _v19_factorIndex))) ((fun
    (_v21_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_length)) => (_v18_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_length _v21_tailIndex))) _v19_factorIndex)))) (fun
    (_v22_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length) (fun (_v23_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductOutsideCoefficients _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v16_length) _v17_nodes _v18_inverseFactors) _v23_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring
    _v7_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_length) _v23_degree))))) _v22_transported)) (linear_product_coefficients_value _v1_F _v2_ring _v16_length (fun
    (_v24_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_length)) => (_v17_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_length _v24_tailIndex))) (fun (_v25_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_length)) => (_v18_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_length _v25_tailIndex))) _v7_point)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v16_length) (fun (_v26_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v17_nodes _v26_factorIndex))) (_v18_inverseFactors
    _v26_factorIndex)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v16_length) (fun (_v27_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v17_nodes _v27_factorIndex))) (_v18_inverseFactors
    _v27_factorIndex)))) (fun (_v28_transported : _v1_F) => (@Eq _v1_F _v28_transported
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v16_length) (fun (_v29_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v17_nodes _v29_factorIndex))) (_v18_inverseFactors
    _v29_factorIndex)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v16_length (fun
    (_v30_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_length)) => (_v17_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_length _v31_tailIndex))) _v30_factorIndex))) ((fun
    (_v32_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_length)) => (_v18_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_length _v32_tailIndex))) _v30_factorIndex)))) (omit_product_fzero
    _v1_F _v2_ring _v16_length (fun (_v33_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v17_nodes _v33_factorIndex))) (_v18_inverseFactors
    _v33_factorIndex))))))))) (fun (_v34_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v35_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (fun (_v40_induction : ((∀ (_v36_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v34_length)), ((∀ (_v37_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v34_length)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v34_length (fun (_v38_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductOutsideCoefficients _v1_F _v2_ring
    _v34_length _v35_selected _v36_nodes _v37_inverseFactors) _v38_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v34_length _v38_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring _v34_length
    _v35_selected (fun (_v39_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v36_nodes _v39_factorIndex)))
    (_v37_inverseFactors _v39_factorIndex)))))) : Prop)) : Prop)) => (fun (_v41_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v34_length))) => (fun (_v42_inverseFactors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)))) (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring _v34_length
    _v35_selected (fun (_v43_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((fun (_v44_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v44_tailIndex))) _v43_factorIndex))) ((fun
    (_v45_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v45_tailIndex))) _v43_factorIndex))))) (fun
    (_v46_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length) (fun (_v47_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductOutsideCoefficients _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v34_length _v35_selected) _v41_nodes _v42_inverseFactors) _v47_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length) _v47_degree))))) _v46_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)))) (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v34_length (fun (_v48_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductOutsideCoefficients _v1_F _v2_ring
    _v34_length _v35_selected (fun (_v49_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (_v41_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v49_tailIndex))) (fun (_v50_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v50_tailIndex)))) _v48_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v34_length _v48_degree)))))) (fun (_v51_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length) (fun (_v52_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductOutsideCoefficients _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v34_length _v35_selected) _v41_nodes _v42_inverseFactors) _v52_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length) _v52_degree))))) _v51_transported))
    (multiply_linear_coefficients_value _v1_F _v2_ring _v34_length (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)) (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)) (linearProductOutsideCoefficients _v1_F _v2_ring
    _v34_length _v35_selected (fun (_v53_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (_v41_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v53_tailIndex))) (fun (_v54_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v54_tailIndex)))) _v7_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)))) (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring _v34_length
    _v35_selected (fun (_v55_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((fun (_v56_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v56_tailIndex))) _v55_factorIndex))) ((fun
    (_v57_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v57_tailIndex))) _v55_factorIndex))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v34_length (fun (_v58_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((linearProductOutsideCoefficients _v1_F _v2_ring _v34_length _v35_selected (fun (_v59_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v59_tailIndex))) (fun (_v60_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v60_tailIndex)))) _v58_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v34_length _v58_degree))))) (fun (_v61_transported : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)))) (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v34_length (fun (_v62_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((linearProductOutsideCoefficients _v1_F _v2_ring
    _v34_length _v35_selected (fun (_v63_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (_v41_nodes (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v63_tailIndex))) (fun (_v64_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v64_tailIndex)))) _v62_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v34_length _v62_degree))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)))) (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length))) _v61_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring _v34_length
    _v35_selected (fun (_v65_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((fun (_v66_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v66_tailIndex))) _v65_factorIndex))) ((fun
    (_v67_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v67_tailIndex))) _v65_factorIndex)))) (_v40_induction
    (fun (_v68_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v68_tailIndex))) (fun (_v69_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v69_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v34_length _v35_selected) (fun (_v70_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v41_nodes _v70_factorIndex))) (_v42_inverseFactors
    _v70_factorIndex)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v34_length _v35_selected) (fun (_v71_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v41_nodes _v71_factorIndex))) (_v42_inverseFactors
    _v71_factorIndex)))) (fun (_v72_transported : _v1_F) => (@Eq _v1_F _v72_transported
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v34_length _v35_selected) (fun (_v73_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v41_nodes _v73_factorIndex))) (_v42_inverseFactors
    _v73_factorIndex)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)))) (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v34_length)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.productOutsideCoordinate _v1_F _v2_ring _v34_length
    _v35_selected (fun (_v74_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((fun (_v75_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v41_nodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v75_tailIndex))) _v74_factorIndex))) ((fun
    (_v76_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v34_length)) => (_v42_inverseFactors
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v34_length _v76_tailIndex))) _v74_factorIndex)))))
    (omit_product_fsucc _v1_F _v2_ring _v34_length _v35_selected (fun (_v77_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_length))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v7_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v41_nodes _v77_factorIndex)))
    (_v42_inverseFactors _v77_factorIndex))))))))))) _v3_length _v4_selected) _v5_nodes _v6_inverseFactors)

theorem lagrangeRowsEvaluation (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v5_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)
    _v3_length)) : ((∀ (_v6_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((∀ (_v7_parameter :
    _v1_F), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v8_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v9_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F
    _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v9_coefficient _v6_coordinate)) _v8_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v7_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v8_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes
    _v5_inverseFactors _v6_coordinate _v7_parameter))) : Prop)) : Prop) :=
  (fun (_v10_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun (_v11_parameter : _v1_F) =>
    (linear_product_outside_coefficients_value _v1_F _v2_ring _v3_length _v10_coordinate _v4_nodes (_v5_inverseFactors
    _v10_coordinate) _v11_parameter)))

theorem lagrangeRowsCardinal (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v5_inverseFactors :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)
    _v3_length)) (_v8_unitLaw : ((∀ (_v6_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((∀
    (_v7_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), (((((_v7_coordinate = _v6_selected) → False)
    : Prop) → ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v6_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v7_coordinate))) (_v5_inverseFactors
    _v6_selected _v7_coordinate)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) : Prop)) : Prop)) :
    Prop)) : ((∀ (_v9_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((∀ (_v10_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v11_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v12_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F _v2_ring _v3_length _v4_nodes
    _v5_inverseFactors) _v12_coefficient _v9_coordinate)) _v11_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_nodes _v10_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v11_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v9_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v10_coordinate)))) : Prop)) : Prop) :=
  (fun (_v13_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun (_v14_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (xmlSumRec% ((fun (_v58_decision : (xmlCoproduct%
    ((_v14_sample = _v13_selected)) ((((_v14_sample = _v13_selected) → False) : Prop)))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v59_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v60_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F
    _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v60_coefficient _v13_selected)) _v59_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v14_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v59_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)))))
    ((rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.finiteCoordinateDecision _v3_length _v14_sample
    _v13_selected)) ((fun (_v15_equal : (_v14_sample = _v13_selected)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (fun (_v16_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v17_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v18_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F
    _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v18_coefficient _v13_selected)) _v17_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v14_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v17_degree))))) _v16_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes
    _v5_inverseFactors _v13_selected (_v4_nodes _v14_sample)) (fun (_v19_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v20_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v21_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F
    _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v21_coefficient _v13_selected)) _v20_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v14_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v20_degree))))) _v19_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v22_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v23_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F
    _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v23_coefficient _v13_selected)) _v22_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v14_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v22_degree))))) (fun (_v24_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v25_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v26_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F
    _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v26_coefficient _v13_selected)) _v25_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v14_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v25_degree))))) _v24_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes
    _v5_inverseFactors _v13_selected (_v4_nodes _v14_sample)) ((lagrangeRowsEvaluation _v1_F _v2_ring _v3_length _v4_nodes
    _v5_inverseFactors) _v13_selected (_v4_nodes _v14_sample))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length) _v13_selected (fun (_v27_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes
    _v5_inverseFactors _v13_selected (_v4_nodes _v27_node)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.lagrangeEvaluation_atSelected _v1_F _v2_ring
    _v3_length _v4_nodes _v5_inverseFactors _v13_selected (_v8_unitLaw _v13_selected)) _v14_sample (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length) _v14_sample (fun (_v28_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_length) _v28_endpoint _v14_sample)) rfl _v13_selected _v15_equal)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)) (fun (_v29_endpoint : _v1_F) => (@Eq _v1_F
    _v29_endpoint (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (xmlSumRec% ((fun (_v35_decision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v36_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v37_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v35_decision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_length _v13_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample))) ((fun (_v30_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample))) => rfl)) ((fun (_v31_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (_v31_different (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample) (fun (_v32_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v32_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length
    _v14_sample) (fun (_v33_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length
    _v14_sample) _v33_value)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length) _v14_sample (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v34_index))) rfl _v13_selected _v15_equal)))))))))))) ((fun
    (_v38_different : (((_v14_sample = _v13_selected) → False) : Prop)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (fun (_v39_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v40_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v41_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F
    _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v41_coefficient _v13_selected)) _v40_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v14_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v40_degree))))) _v39_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes
    _v5_inverseFactors _v13_selected (_v4_nodes _v14_sample)) (fun (_v42_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v43_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v44_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F
    _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v44_coefficient _v13_selected)) _v43_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v14_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v43_degree))))) _v42_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v45_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v46_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F
    _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v46_coefficient _v13_selected)) _v45_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v14_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v45_degree))))) (fun (_v47_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v48_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v49_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => ((lagrangeRows _v1_F
    _v2_ring _v3_length _v4_nodes _v5_inverseFactors) _v49_coefficient _v13_selected)) _v48_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v14_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v48_degree))))) _v47_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.lagrangeEvaluation _v1_F _v2_ring _v3_length _v4_nodes
    _v5_inverseFactors _v13_selected (_v4_nodes _v14_sample)) ((lagrangeRowsEvaluation _v1_F _v2_ring _v3_length _v4_nodes
    _v5_inverseFactors) _v13_selected (_v4_nodes _v14_sample))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteInterpolation.lagrangeEvaluation_atOther _v1_F _v2_ring
    _v3_length _v4_nodes _v5_inverseFactors _v13_selected _v14_sample _v38_different))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)) (fun (_v50_endpoint : _v1_F) => (@Eq _v1_F
    _v50_endpoint (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (xmlSumRec% ((fun (_v55_decision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v56_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v57_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v55_decision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_length _v13_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample))) ((fun (_v51_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) ((fun (_v52_equalDegree : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample))) => (_v38_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v3_length _v14_sample _v13_selected (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length
    _v13_selected) (fun (_v53_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v53_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_length _v13_selected))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)
    _v52_equalDegree)))) _v51_equal)))) ((fun (_v54_different : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_length _v13_selected) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v14_sample)) → False) : Prop))
    => rfl))))))))))

theorem lagrange_synthesis_evaluation (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v5_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)
    _v3_length)) (_v10_cardinalEvaluations : ((∀ (_v6_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)),
    ((∀ (_v7_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v8_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v9_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_weights
    _v9_coefficient _v6_coordinate)) _v8_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v7_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v8_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v6_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v7_coordinate)))) : Prop)) : Prop)) (_v11_samples :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) : ((∀ (_v12_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v13_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v14_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v15_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v14_coefficient _v15_sample) (_v11_samples
    _v15_sample))))) _v13_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v12_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v13_degree))))) = (_v11_samples _v12_coordinate))) : Prop)
    :=
  (fun (_v16_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (_v11_samples _v16_node)) (fun (_v17_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v18_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v19_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v20_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v19_coefficient _v20_sample) (_v11_samples _v20_sample))))) _v18_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v18_degree))))) _v17_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v16_node)) (fun (_v21_endpoint :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v22_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v23_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v24_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v23_coefficient _v24_sample) (_v11_samples _v24_sample))))) _v22_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v22_degree))))) _v21_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v25_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v25_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v25_node)))) (fun (_v26_endpoint
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v27_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v28_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v29_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v28_coefficient _v29_sample) (_v11_samples _v29_sample))))) _v27_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v27_degree))))) _v26_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v30_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v31_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v31_degree _v30_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v31_degree))) (_v11_samples _v30_node)))))) (fun
    (_v32_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun
    (_v33_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v34_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v35_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v34_coefficient _v35_sample) (_v11_samples
    _v35_sample))))) _v33_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v33_degree))))) _v32_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v36_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v37_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v36_degree _v37_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v36_degree))) (_v11_samples _v37_node)))))) (fun
    (_v38_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun
    (_v39_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v40_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v41_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v40_coefficient _v41_sample) (_v11_samples
    _v41_sample))))) _v39_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v39_degree))))) _v38_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v42_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v43_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v42_degree _v43_node) (_v11_samples _v43_node)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v42_degree))))))) (fun
    (_v44_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun
    (_v45_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v46_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v47_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v46_coefficient _v47_sample) (_v11_samples
    _v47_sample))))) _v45_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v45_degree))))) _v44_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v48_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v49_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v50_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v49_coefficient _v50_sample) (_v11_samples _v50_sample))))) _v48_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v48_degree))))) (fun (_v51_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v52_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v53_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v54_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v53_coefficient _v54_sample) (_v11_samples _v54_sample))))) _v52_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v52_degree))))) _v51_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v55_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v56_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v55_degree _v56_node) (_v11_samples _v56_node)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v55_degree)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v3_length (fun (_v57_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v58_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v57_degree _v58_node) (_v11_samples _v58_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v57_degree)))) (fun
    (_v59_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v60_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v59_degree _v60_node) (_v11_samples
    _v60_node)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v59_degree)))))) (fun (_v61_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul
    _v1_F _v2_ring _v3_length (fun (_v62_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v61_index _v62_node) (_v11_samples
    _v62_node))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v61_index))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v63_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v64_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v63_degree _v64_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v63_degree))) (_v11_samples _v64_node))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v3_length (fun (_v65_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v66_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v65_degree _v66_node) (_v11_samples _v66_node)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v65_degree)))))) (fun
    (_v67_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v68_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v67_degree _v68_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v67_degree))) (_v11_samples _v68_node))))) (fun (_v69_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr
    _v1_F _v2_ring _v3_length (fun (_v70_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v69_index _v70_node) (_v11_samples _v70_node)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index)))) (fun
    (_v71_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v69_index _v71_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index))) (_v11_samples _v71_node))) (fun
    (_v72_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index)) (_v11_samples
    _v72_index))) (fun (_v73_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index) (_v11_samples
    _v72_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index))) _v73_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_samples _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index)))) (fun (_v74_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v69_index _v72_index) (_v11_samples _v72_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index)))
    _v74_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index) (_v11_samples
    _v72_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index))) (fun (_v75_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v69_index _v72_index) (_v11_samples _v72_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index)))
    _v75_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_samples _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (_v5_weights _v69_index _v72_index) (_v11_samples
    _v72_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index)) (_v11_samples
    _v72_index))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_samples _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index))) (fun (_v76_value : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v11_samples _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index) _v76_value))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index)) (_v11_samples
    _v72_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (_v11_samples _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v69_index _v72_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index))) (_v11_samples _v72_index))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index))) (_v11_samples _v72_index)) (fun (_v77_endpoint
    : _v1_F) => (@Eq _v1_F _v77_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index))) (_v11_samples _v72_index)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v69_index _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_nodes _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index)) (_v11_samples
    _v72_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (_v5_weights _v69_index _v72_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v69_index)) (_v11_samples _v72_index)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v78_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v79_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v79_degree _v78_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v79_degree))) (_v11_samples _v78_node))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring _v3_length _v3_length (fun (_v80_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun (_v81_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v80_degree _v81_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v80_degree))) (_v11_samples _v81_node))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v82_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v82_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v82_node))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v3_length (fun (_v83_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v84_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v84_degree _v83_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v84_degree))) (_v11_samples _v83_node))))) (fun
    (_v85_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v85_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v85_node))) (fun (_v86_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_length (fun (_v87_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v88_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_weights _v88_coefficient _v86_index)) _v87_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v87_degree))))) (_v11_samples _v86_index)) (fun
    (_v89_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun
    (_v90_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v90_degree _v86_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v90_degree))) (_v11_samples _v86_index))))
    _v89_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun
    (_v91_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v91_degree _v86_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v91_degree))) (_v11_samples _v86_index)))) (fun
    (_v92_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun
    (_v93_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v93_degree _v86_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v93_degree))) (_v11_samples _v86_index))))
    _v92_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v94_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v95_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_weights
    _v95_coefficient _v86_index)) _v94_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v94_degree))))) (_v11_samples _v86_index))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v96_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v97_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_weights
    _v97_coefficient _v86_index)) _v96_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v96_degree))))) (_v11_samples _v86_index)) (fun
    (_v98_endpoint : _v1_F) => (@Eq _v1_F _v98_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v99_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v100_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_weights
    _v100_coefficient _v86_index)) _v99_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v99_degree))))) (_v11_samples _v86_index)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v101_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v5_weights _v101_degree _v86_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v101_degree))) (_v11_samples _v86_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_F _v2_ring _v3_length (fun (_v102_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (_v5_weights _v102_degree _v86_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v102_degree)))) (_v11_samples _v86_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v86_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v86_index)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v103_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v104_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_weights
    _v104_coefficient _v86_index)) _v103_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v103_degree))))) (fun (_v105_value : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v106_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((fun (_v107_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (_v5_weights
    _v107_coefficient _v86_index)) _v106_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes
    _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v106_degree))))) (_v11_samples _v86_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v105_value (_v11_samples _v86_index)))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v86_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v10_cardinalEvaluations _v86_index
    _v16_node)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v16_node))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_single _v1_F _v2_ring _v3_length _v16_node (fun (_v108_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v108_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v108_node))) (fun (_v109_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun (_v110_different : (((_v109_other = _v16_node) → False)
    : Prop)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v11_samples _v109_other)) (fun (_v111_endpoint :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v109_other)) _v111_endpoint))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v109_other)) (fun (_v112_endpoint
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v109_other)) _v112_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (_v11_samples _v109_other)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (fun (_v113_value : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v109_other))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v113_value (_v11_samples _v109_other)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (xmlSumRec% ((fun (_v117_decision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v118_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v119_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v117_decision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_length _v109_other) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node))) ((fun (_v114_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) ((fun (_v115_sameDegree : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node))) => (_v110_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v3_length _v109_other _v16_node _v115_sameDegree)))
    _v114_equal)))) ((fun (_v116_different : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v109_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) → False) : Prop)) => rfl)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (_v11_samples _v109_other)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (_v11_samples _v16_node)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (fun (_v120_value : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) (_v11_samples _v16_node))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v120_value (_v11_samples _v16_node)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (xmlSumRec% ((fun (_v123_decision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v124_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v125_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v123_decision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_length _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node))) ((fun (_v121_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node))) => rfl)) ((fun (_v122_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v16_node)) → False) : Prop)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (_v122_different rfl))))))) (_v11_samples _v16_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul
    _v1_F _v2_ring (_v11_samples _v16_node))))

def rankRowsForTheActualPackedCoordinateTensor (_v1_carrier : Type) (_v2_firstLegType : Type) (_v3_secondLegType : Type)
    (_v4_thirdLegType : Type) (_v5_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_carrier))
    (_v6_firstEnumeration : (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_firstLegType)) (_v7_secondEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_secondLegType)) (_v8_thirdEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_thirdLegType)) (_v9_actualTensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType))
    (_v10_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_rankRows :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier _v2_firstLegType _v3_secondLegType
    _v4_thirdLegType _v5_ring _v9_actualTensor _v10_rank)) : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition
    _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor))) _v5_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor)) _v10_rank) :=
  ((fun (_v12_atDeclaredType : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor))) _v5_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor)) _v10_rank)) => _v12_atDeclaredType) (PSigma.mk (fun (_v13_rankTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) => (fun (_v14_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)))) => ((PSigma.fst _v11_rankRows)
    _v13_rankTerm (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_firstLegType _v6_firstEnumeration
    _v14_tensorCoordinate)))) (PSigma.mk (fun (_v15_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) =>
    (fun (_v16_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor)))) => ((PSigma.fst (PSigma.snd _v11_rankRows)) _v15_rankTerm
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType _v7_secondEnumeration _v16_tensorCoordinate))))
    (PSigma.mk (fun (_v17_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) => (fun (_v18_tensorCoordinate
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v11_rankRows))) _v17_rankTerm (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    _v18_tensorCoordinate)))) (fun (_v19_xCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor)))) => (fun (_v20_yCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor)))) => (fun (_v21_zCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor)))) => (@Eq.ndrec _v1_carrier (_v9_actualTensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_firstLegType _v6_firstEnumeration _v19_xCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)) (fun
    (_v22_transport : _v1_carrier) => (@Eq _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)) _v19_xCoordinate _v20_yCoordinate
    _v21_zCoordinate) _v22_transport)) (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor_coefficient _v1_carrier
    _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration
    _v9_actualTensor _v19_xCoordinate _v20_yCoordinate _v21_zCoordinate)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor))) _v5_ring _v10_rank (fun (_v23_rankTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) => (fun (_v24_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)))) => ((PSigma.fst _v11_rankRows)
    _v23_rankTerm (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_firstLegType _v6_firstEnumeration
    _v24_tensorCoordinate)))) (fun (_v25_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) => (fun
    (_v26_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType
    _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)))) => ((PSigma.fst
    (PSigma.snd _v11_rankRows)) _v25_rankTerm (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType
    _v7_secondEnumeration _v26_tensorCoordinate)))) (fun (_v27_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v10_rank)) => (fun (_v28_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor)))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v11_rankRows))) _v27_rankTerm
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration _v28_tensorCoordinate)))))
    _v19_xCoordinate _v20_yCoordinate _v21_zCoordinate) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_rankRows)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_firstLegType _v6_firstEnumeration _v19_xCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate))))))))))

def composeRankRowsForTheActualPackedProduct (_v1_carrier : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_carrier)) (_v3_actualPackedLeftTensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_carrier)) (_v4_actualPackedRightTensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_carrier)) (_v5_leftRank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rightRank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_exactLeftRankRows : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    _v3_actualPackedLeftTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier _v3_actualPackedLeftTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    _v3_actualPackedLeftTensor)) _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier
    _v3_actualPackedLeftTensor) _v5_leftRank)) (_v8_exactRightRankRows :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    _v4_actualPackedRightTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier _v4_actualPackedRightTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    _v4_actualPackedRightTensor)) _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier
    _v4_actualPackedRightTensor) _v6_rightRank)) : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (ScheduleData.packedProduct _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v4_actualPackedRightTensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    (ScheduleData.packedProduct _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v4_actualPackedRightTensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (ScheduleData.packedProduct _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v4_actualPackedRightTensor))) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedProduct _v1_carrier _v2_ring
    _v3_actualPackedLeftTensor _v4_actualPackedRightTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftRank
    _v6_rightRank)) :=
  (rankRowsForTheActualPackedCoordinateTensor _v1_carrier (PSigma (fun (_v9_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    _v3_actualPackedLeftTensor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier _v4_actualPackedRightTensor)))) (PSigma (fun (_v10_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    _v3_actualPackedLeftTensor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier _v4_actualPackedRightTensor)))) (PSigma (fun (_v11_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    _v3_actualPackedLeftTensor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier _v4_actualPackedRightTensor)))) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier _v3_actualPackedLeftTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    _v4_actualPackedRightTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier _v3_actualPackedLeftTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    _v4_actualPackedRightTensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    _v3_actualPackedLeftTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier _v4_actualPackedRightTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    _v3_actualPackedLeftTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier _v4_actualPackedRightTensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier _v3_actualPackedLeftTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    _v4_actualPackedRightTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier _v3_actualPackedLeftTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    _v4_actualPackedRightTensor))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    _v3_actualPackedLeftTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier _v3_actualPackedLeftTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    _v3_actualPackedLeftTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier _v4_actualPackedRightTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    _v4_actualPackedRightTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier _v4_actualPackedRightTensor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier _v3_actualPackedLeftTensor)
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier _v4_actualPackedRightTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_leftRank _v6_rightRank)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.productDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    _v3_actualPackedLeftTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier _v3_actualPackedLeftTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    _v3_actualPackedLeftTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier _v4_actualPackedRightTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    _v4_actualPackedRightTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier _v4_actualPackedRightTensor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier _v3_actualPackedLeftTensor)
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier _v4_actualPackedRightTensor) _v5_leftRank _v6_rightRank
    _v7_exactLeftRankRows _v8_exactRightRankRows))

def rankRowsForAllActualPackedPowers (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_carrier)) (_v3_actualPackedLeftTensor : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_carrier))
    (_v4_baseRank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_copyCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_exactBaseRankRows :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    _v3_actualPackedLeftTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier _v3_actualPackedLeftTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    _v3_actualPackedLeftTensor)) _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier
    _v3_actualPackedLeftTensor) _v4_baseRank)) : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v5_copyCount)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v5_copyCount)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v5_copyCount))) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_actualPackedLeftTensor _v5_copyCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_baseRank _v5_copyCount)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_natural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v7_natural)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v7_natural)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v7_natural))) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_actualPackedLeftTensor _v7_natural)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_baseRank _v7_natural)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v8_transport : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier (CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_actualPackedLeftTensor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_carrier (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_transport)) ((fun (_v9_atDeclaredType :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (ScheduleData.packedDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (ScheduleData.packedDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v9_atDeclaredType) (PSigma.mk (fun (_v10_rankTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v11_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v11_tensorCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk
    (fun (_v12_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v13_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring))) (PSigma.mk (fun (_v14_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v15_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring))) (fun (_v16_xCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v17_yCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v18_zCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec _v1_carrier
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v19_transport : _v1_carrier) => (@Eq _v1_carrier
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate _v17_yCoordinate _v18_zCoordinate) _v19_transport)) (@Eq.ndrec _v1_carrier
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v18_zCoordinate) (fun (_v20_transport : _v1_carrier) => (@Eq
    _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate _v17_yCoordinate _v18_zCoordinate) _v20_transport)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_yCoordinate (fun (_v21_transport :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq _v1_carrier
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate _v17_yCoordinate _v18_zCoordinate) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier
    (ScheduleData.packedDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_xCoordinate _v21_transport _v18_zCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v17_yCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v22_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v17_yCoordinate) _v22_transport))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v17_yCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v17_yCoordinate) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v17_yCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v23_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v23_transport
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v18_zCoordinate (fun (_v24_transport : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq
    _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v18_zCoordinate)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v24_transport))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v18_zCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v25_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v18_zCoordinate) _v25_transport))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v18_zCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v18_zCoordinate) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v18_zCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v26_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v26_transport
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v27_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v28_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v28_tensorCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v29_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v30_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring))) (fun (_v31_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v32_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)))) _v16_xCoordinate _v17_yCoordinate
    _v18_zCoordinate) (@Eq.ndrec _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v33_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v34_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v34_tensorCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v35_rankTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v36_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring))) (fun (_v37_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v38_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)))) _v16_xCoordinate _v17_yCoordinate
    _v18_zCoordinate) (fun (_v39_transport : _v1_carrier) => (@Eq _v1_carrier _v39_transport
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v40_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v41_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v41_tensorCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v42_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v43_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring))) (fun (_v44_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v45_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)))) _v16_xCoordinate _v17_yCoordinate
    _v18_zCoordinate))) rfl ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_xCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec
    _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier
    _v2_ring)) (fun (_v46_transport : _v1_carrier) => (@Eq _v1_carrier
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v47_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v48_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v48_tensorCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v49_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v50_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring))) (fun (_v51_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v52_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)))) _v16_xCoordinate _v17_yCoordinate
    _v18_zCoordinate) _v46_transport)) (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (fun (_v53_transport : _v1_carrier) =>
    (@Eq _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v54_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v55_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v55_tensorCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v56_rankTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v57_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring))) (fun (_v58_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v59_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)))) _v16_xCoordinate _v17_yCoordinate
    _v18_zCoordinate) _v53_transport)) (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (fun (_v60_transport : _v1_carrier) => (@Eq
    _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v61_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v62_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v62_tensorCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v63_rankTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v64_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring))) (fun (_v65_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v66_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)))) _v16_xCoordinate _v17_yCoordinate
    _v18_zCoordinate) _v60_transport)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_carrier _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v67_onlyRankTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v68_rankTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v69_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v69_tensorCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v67_onlyRankTerm _v16_xCoordinate) ((fun (_v70_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v71_tensorCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring))) _v67_onlyRankTerm _v17_yCoordinate)) ((fun
    (_v72_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v73_tensorCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring))) _v67_onlyRankTerm _v18_zCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_xCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)) (fun (_v74_transport : _v1_carrier) => (@Eq
    _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_xCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_carrier _v2_ring _v74_transport
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier
    _v2_ring)) (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring)) (fun (_v75_transport : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_carrier _v2_ring _v75_transport
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_carrier
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_xCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_baseRank rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_baseRank
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v76_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v76_transport
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_baseRank rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_zero _v4_baseRank))) (fun (_v77_preceding :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v78_induction :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v77_preceding)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v77_preceding)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor _v77_preceding))) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_actualPackedLeftTensor _v77_preceding)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_baseRank _v77_preceding)))
    => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_baseRank _v77_preceding) _v4_baseRank) (fun (_v79_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition
    _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v77_preceding)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier (CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_actualPackedLeftTensor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v77_preceding))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (CatalyticInduction.packedCopies _v1_carrier _v2_ring _v3_actualPackedLeftTensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v77_preceding)))) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_actualPackedLeftTensor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v77_preceding))) _v79_transport))
    (composeRankRowsForTheActualPackedProduct _v1_carrier _v2_ring (CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_actualPackedLeftTensor _v77_preceding) _v3_actualPackedLeftTensor (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_baseRank _v77_preceding) _v4_baseRank _v78_induction _v6_exactBaseRankRows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_baseRank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v77_preceding)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_baseRank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v77_preceding)) (fun (_v80_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v80_transport
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_baseRank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v77_preceding)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_baseRank _v77_preceding) _v4_baseRank) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v4_baseRank
    _v77_preceding))))) _v5_copyCount)

def rankRowsOfAPackedCoordinateTensorGiveRankRowsInTheOriginalFiniteSideTypes (_v1_carrier : Type) (_v2_firstLegType : Type)
    (_v3_secondLegType : Type) (_v4_thirdLegType : Type) (_v5_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_carrier)) (_v6_firstEnumeration : (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_firstLegType))
    (_v7_secondEnumeration : (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_secondLegType)) (_v8_thirdEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_thirdLegType)) (_v9_actualTensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType))
    (_v10_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_packedRankRows :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor))) _v5_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor)) _v10_rank)) : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v5_ring _v9_actualTensor _v10_rank) :=
  ((fun (_v12_atDeclaredType : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_carrier _v2_firstLegType
    _v3_secondLegType _v4_thirdLegType _v5_ring _v9_actualTensor _v10_rank)) => _v12_atDeclaredType) (PSigma.mk (fun
    (_v13_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) => (fun (_v14_tensorCoordinate :
    _v2_firstLegType) => ((PSigma.fst _v11_packedRankRows) _v13_rankTerm (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    _v2_firstLegType _v6_firstEnumeration _v14_tensorCoordinate)))) (PSigma.mk (fun (_v15_rankTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) => (fun (_v16_tensorCoordinate : _v3_secondLegType) =>
    ((PSigma.fst (PSigma.snd _v11_packedRankRows)) _v15_rankTerm (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    _v3_secondLegType _v7_secondEnumeration _v16_tensorCoordinate)))) (PSigma.mk (fun (_v17_rankTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) => (fun (_v18_tensorCoordinate : _v4_thirdLegType) =>
    ((PSigma.fst (PSigma.snd (PSigma.snd _v11_packedRankRows))) _v17_rankTerm
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v18_tensorCoordinate)))) (fun
    (_v19_xCoordinate : _v2_firstLegType) => (fun (_v20_yCoordinate : _v3_secondLegType) => (fun (_v21_zCoordinate :
    _v4_thirdLegType) => (@Eq.ndrec _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType _v6_firstEnumeration _v19_xCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)) (fun
    (_v22_transport : _v1_carrier) => (@Eq _v1_carrier (_v9_actualTensor _v19_xCoordinate _v20_yCoordinate _v21_zCoordinate)
    _v22_transport)) (@Eq.ndrec _v1_carrier (_v9_actualTensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v2_firstLegType _v6_firstEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType
    _v6_firstEnumeration _v19_xCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType
    _v7_secondEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration
    _v20_yCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate))) (fun
    (_v23_transport : _v1_carrier) => (@Eq _v1_carrier (_v9_actualTensor _v19_xCoordinate _v20_yCoordinate _v21_zCoordinate)
    _v23_transport)) (@Eq.ndrec _v1_carrier (_v9_actualTensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v2_firstLegType _v6_firstEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType
    _v6_firstEnumeration _v19_xCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType
    _v7_secondEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration
    _v20_yCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate))) (fun
    (_v24_transport : _v1_carrier) => (@Eq _v1_carrier _v24_transport (_v9_actualTensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_firstLegType _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType _v6_firstEnumeration _v19_xCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate))))) rfl
    (_v9_actualTensor _v19_xCoordinate _v20_yCoordinate _v21_zCoordinate) (@Eq.ndrec _v1_carrier (_v9_actualTensor
    _v19_xCoordinate _v20_yCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate))) (fun
    (_v25_transport : _v1_carrier) => (@Eq _v1_carrier (_v9_actualTensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v2_firstLegType _v6_firstEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType
    _v6_firstEnumeration _v19_xCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType
    _v7_secondEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration
    _v20_yCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)))
    _v25_transport)) (@Eq.ndrec _v1_carrier (_v9_actualTensor _v19_xCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate))) (fun
    (_v26_transport : _v1_carrier) => (@Eq _v1_carrier (_v9_actualTensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v2_firstLegType _v6_firstEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType
    _v6_firstEnumeration _v19_xCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType
    _v7_secondEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration
    _v20_yCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)))
    _v26_transport)) (@Eq.ndrec _v2_firstLegType (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_firstLegType
    _v6_firstEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType _v6_firstEnumeration
    _v19_xCoordinate)) (fun (_v27_transport : _v2_firstLegType) => (@Eq _v1_carrier (_v9_actualTensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_firstLegType _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType _v6_firstEnumeration _v19_xCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)))
    (_v9_actualTensor _v27_transport (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate))))) rfl
    _v19_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex _v2_firstLegType _v6_firstEnumeration
    _v19_xCoordinate)) (_v9_actualTensor _v19_xCoordinate _v20_yCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v4_thirdLegType _v8_thirdEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType
    _v8_thirdEnumeration _v21_zCoordinate))) (@Eq.ndrec _v3_secondLegType (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    _v3_secondLegType _v7_secondEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType
    _v7_secondEnumeration _v20_yCoordinate)) (fun (_v28_transport : _v3_secondLegType) => (@Eq _v1_carrier (_v9_actualTensor
    _v19_xCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)))
    (_v9_actualTensor _v19_xCoordinate _v28_transport (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType
    _v8_thirdEnumeration (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration
    _v21_zCoordinate))))) rfl _v20_yCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex _v3_secondLegType
    _v7_secondEnumeration _v20_yCoordinate))) (_v9_actualTensor _v19_xCoordinate _v20_yCoordinate _v21_zCoordinate) (@Eq.ndrec
    _v4_thirdLegType (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)) (fun
    (_v29_transport : _v4_thirdLegType) => (@Eq _v1_carrier (_v9_actualTensor _v19_xCoordinate _v20_yCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)))
    (_v9_actualTensor _v19_xCoordinate _v20_yCoordinate _v29_transport))) rfl _v21_zCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor
    _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration
    _v8_thirdEnumeration _v9_actualTensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType
    _v6_firstEnumeration _v19_xCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType
    _v7_secondEnumeration _v20_yCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType
    _v8_thirdEnumeration _v21_zCoordinate)) (@Eq.ndrec _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType
    _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType _v6_firstEnumeration _v19_xCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)) (fun
    (_v30_transport : _v1_carrier) => (@Eq _v1_carrier _v30_transport ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_carrier _v2_firstLegType _v3_secondLegType
    _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType _v6_firstEnumeration _v19_xCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)))) rfl
    (_v9_actualTensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_firstLegType _v6_firstEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType _v6_firstEnumeration _v19_xCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_secondLegType _v7_secondEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_thirdLegType _v8_thirdEnumeration
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate)))
    (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor_coefficient _v1_carrier _v2_firstLegType _v3_secondLegType
    _v4_thirdLegType _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_actualTensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType _v6_firstEnumeration _v19_xCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate))))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_carrier _v2_firstLegType _v3_secondLegType _v4_thirdLegType
    _v5_ring _v10_rank (fun (_v31_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) => (fun
    (_v32_tensorCoordinate : _v2_firstLegType) => ((PSigma.fst _v11_packedRankRows) _v31_rankTerm
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType _v6_firstEnumeration _v32_tensorCoordinate)))) (fun
    (_v33_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) => (fun (_v34_tensorCoordinate :
    _v3_secondLegType) => ((PSigma.fst (PSigma.snd _v11_packedRankRows)) _v33_rankTerm
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v34_tensorCoordinate)))) (fun
    (_v35_rankTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_rank)) => (fun (_v36_tensorCoordinate :
    _v4_thirdLegType) => ((PSigma.fst (PSigma.snd (PSigma.snd _v11_packedRankRows))) _v35_rankTerm
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v36_tensorCoordinate)))))
    _v19_xCoordinate _v20_yCoordinate _v21_zCoordinate) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_packedRankRows)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_firstLegType _v6_firstEnumeration _v19_xCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_secondLegType _v7_secondEnumeration _v20_yCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_thirdLegType _v8_thirdEnumeration _v21_zCoordinate))))))))))

opaque theCanonicallyPackedBalancedSeedHasItsExactConvolutionRankRows (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_inputPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (_v5_recoveryWeights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (_v6_recovery : (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.ConvolutionPowerRecovery _v1_F
    _v2_ring _v3_inputPredecessor _v4_nodes _v5_recoveryWeights)) :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F
    _v2_ring _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F
    _v2_ring _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F
    _v2_ring _v3_inputPredecessor))) _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F _v2_ring _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) :=
  (rankRowsForTheActualPackedCoordinateTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DiagonalConvolutionPower.BalancedConvolutionFirst _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DiagonalConvolutionPower.BalancedConvolutionSecond _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DiagonalConvolutionPower.BalancedConvolutionThird _v3_inputPredecessor)
    _v2_ring (CatalyticInduction.theCanonicalBalancedConvolutionFirstEnumeration _v3_inputPredecessor)
    (CatalyticInduction.theCanonicalBalancedConvolutionSecondEnumeration _v3_inputPredecessor)
    (CatalyticInduction.theCanonicalBalancedConvolutionThirdEnumeration _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DiagonalConvolutionPower.diagonalConvolutionBalance _v1_F _v2_ring
    _v3_inputPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DiagonalConvolutionPower.diagonalConvolutionBalanceDecomposition _v1_F
    _v2_ring _v3_inputPredecessor
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolutionDecomposition _v1_F _v2_ring
    _v3_inputPredecessor _v4_nodes _v5_recoveryWeights _v6_recovery)))

def theActualPackedRestrictionSuppliesMatrixRankRows (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_inputPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_copies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (_v7_recoveryWeights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (_v8_recovery : (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.ConvolutionPowerRecovery _v1_F
    _v2_ring _v3_inputPredecessor _v6_nodes _v7_recoveryWeights)) (_v9_restriction : (ScheduleData.PackedRestriction _v1_F
    _v2_ring (CatalyticInduction.packedCopies _v1_F _v2_ring (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F
    _v2_ring _v3_inputPredecessor) _v4_copies) (ScheduleData.packedSquare _v1_F _v2_ring _v5_side))) :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F _v2_ring _v5_side _v5_side _v5_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v4_copies))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v4_copies) (fun (_v10_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F _v2_ring _v5_side _v5_side _v5_side
    _v10_transport)) (rankRowsOfAPackedCoordinateTensorGiveRankRowsInTheOriginalFiniteSideTypes _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_side _v5_side) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v5_side _v5_side) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_side _v5_side) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_side)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_side) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v5_side)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v5_side)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_side) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_side)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v5_side) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v5_side)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_side) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_side) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v5_side) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v5_side))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v5_side _v5_side _v5_side)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v4_copies)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (CatalyticInduction.packedCopies _v1_F _v2_ring (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F _v2_ring
    _v3_inputPredecessor) _v4_copies))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F (CatalyticInduction.packedCopies _v1_F _v2_ring
    (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F _v2_ring _v3_inputPredecessor) _v4_copies)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (CatalyticInduction.packedCopies _v1_F _v2_ring (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F _v2_ring
    _v3_inputPredecessor) _v4_copies))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (ScheduleData.packedSquare _v1_F _v2_ring _v5_side)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    (ScheduleData.packedSquare _v1_F _v2_ring _v5_side))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (ScheduleData.packedSquare _v1_F _v2_ring _v5_side))) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (CatalyticInduction.packedCopies _v1_F _v2_ring (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F _v2_ring
    _v3_inputPredecessor) _v4_copies))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F (CatalyticInduction.packedCopies _v1_F _v2_ring
    (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F _v2_ring _v3_inputPredecessor) _v4_copies)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (CatalyticInduction.packedCopies _v1_F _v2_ring (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F _v2_ring
    _v3_inputPredecessor) _v4_copies))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (CatalyticInduction.packedCopies _v1_F _v2_ring (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F _v2_ring
    _v3_inputPredecessor) _v4_copies)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (ScheduleData.packedSquare
    _v1_F _v2_ring _v5_side)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v4_copies) _v9_restriction (rankRowsForAllActualPackedPowers
    _v1_F _v2_ring (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F _v2_ring _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v4_copies
    (theCanonicallyPackedBalancedSeedHasItsExactConvolutionRankRows _v1_F _v2_ring _v3_inputPredecessor _v6_nodes
    _v7_recoveryWeights _v8_recovery)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v4_copies)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerPowerFlatten
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v4_copies))

def theActualPackedBalancedConvolutionRestrictionGivesTheSameDoublingSeed (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_copies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))))) (_v7_recoveryWeights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision)))) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))))) (_v8_recovery :
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.ConvolutionPowerRecovery _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision)) _v6_nodes _v7_recoveryWeights)) (_v9_restriction : (ScheduleData.PackedRestriction _v1_F _v2_ring
    (CatalyticInduction.packedCopies _v1_F _v2_ring (CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))) _v4_copies) (ScheduleData.packedSquare _v1_F _v2_ring _v5_side))) (_v10_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) (_v11_positiveCopies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_copies)) (_v12_growth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameter _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v4_copies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) : (PSigma
    (fun (_v13_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F _v2_ring
    _v5_side _v5_side _v5_side (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v4_copies)))) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_side) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v4_copies)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_side (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v3_precision))))))) :=
  (PSigma.mk (theActualPackedRestrictionSuppliesMatrixRankRows _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v3_precision)) _v4_copies _v5_side _v6_nodes
    _v7_recoveryWeights _v8_recovery _v9_restriction)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedNumericalBounds _v3_precision _v4_copies
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))) _v5_side _v10_positivePrecision _v11_positiveCopies
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DiagonalConvolutionPower.doublingSeedConvolutionRankWidth _v3_precision)
    _v12_growth))

def constantInterpolationUnitDifferences (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (_v7_unitDifferences : (∀ (_v5_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))), (∀ (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))),
    (((_v5_first = _v6_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v4_nodes _v5_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v4_nodes _v6_second)))))))) : (∀ (_v8_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))), (∀
    (_v9_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))), ((((_v8_first = _v9_second) → False) : Prop) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v4_nodes _v9_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v4_nodes _v8_first))))))) :=
  (fun (_v10_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) => (fun (_v11_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (fun (_v12_distinct : (((_v10_first = _v11_second) →
    False) : Prop)) => (_v7_unitDifferences _v11_second _v10_first (fun (_v13_equal : (_v11_second = _v10_first)) =>
    (_v12_distinct (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)) _v11_second (fun (_v14_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))
    _v14_endpoint _v11_second)) rfl _v10_first _v13_equal)))))))

def constantInterpolationWeights (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (_v7_unitDifferences : (∀ (_v5_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))), (∀ (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))),
    (((_v5_first = _v6_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v4_nodes _v5_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v4_nodes _v6_second)))))))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))
    :=
  ((lagrangeRows _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes
    (lagrangeInverseFactorsFromUnits _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes
    (constantInterpolationUnitDifferences _v1_K _v2_ring _v3_degree _v4_nodes _v7_unitDifferences)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree))

theorem constantInterpolationWeightsCorrect (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (_v8_unitDifferences : (∀ (_v5_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))), (∀ (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))), (∀
    (_v7_distinct : ((_v5_first = _v6_second) → False)), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v4_nodes _v5_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v4_nodes _v6_second)))))))) : ((∀ (_v9_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v10_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((constantInterpolationWeights _v1_K _v2_ring _v3_degree
    _v4_nodes _v8_unitDifferences) _v10_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v11_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v9_coefficients _v11_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v4_nodes _v10_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v11_coefficient)))))))) = (_v9_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)))) : Prop) :=
  (fun (_v12_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => ((bounded_interpolation_unique _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes (fun (_v13_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (fun
    (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) => (fun (_v15_distinct : (((_v13_first = _v14_second) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.unitWitness_isUnit _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v4_nodes _v14_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v4_nodes _v13_first)))
    ((constantInterpolationUnitDifferences _v1_K _v2_ring _v3_degree _v4_nodes _v8_unitDifferences) _v13_first _v14_second
    _v15_distinct))))) (fun (_v16_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v17_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((lagrangeRows _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes (lagrangeInverseFactorsFromUnits _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes (constantInterpolationUnitDifferences _v1_K
    _v2_ring _v3_degree _v4_nodes _v8_unitDifferences))) _v16_coefficient _v17_sample) ((fun (_v18_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v19_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v12_coefficients _v19_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v4_nodes
    _v18_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) _v19_degree)))))) _v17_sample))))) _v12_coefficients (lagrange_synthesis_evaluation _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes (lagrangeRows _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes (lagrangeInverseFactorsFromUnits _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes (constantInterpolationUnitDifferences _v1_K
    _v2_ring _v3_degree _v4_nodes _v8_unitDifferences))) (lagrangeRowsCardinal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes (lagrangeInverseFactorsFromUnits _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes (constantInterpolationUnitDifferences _v1_K
    _v2_ring _v3_degree _v4_nodes _v8_unitDifferences)) (lagrangeInverseFactorsUnitLaw _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v4_nodes (constantInterpolationUnitDifferences _v1_K
    _v2_ring _v3_degree _v4_nodes _v8_unitDifferences))) (fun (_v20_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v21_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v12_coefficients _v21_degree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v4_nodes _v20_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)
    _v21_degree)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)))

abbrev DoublingPathData (_v1_diagonalParameter : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_level : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v3_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v4_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (DoublingPath.DoublingPathPrefix _v1_diagonalParameter
    _v2_level _v3_steps _v4_rows)))))

def assembleDoublingPathData (_v1_diagonalParameter : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_level :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) (_v5_prefix : (DoublingPath.DoublingPathPrefix
    _v1_diagonalParameter _v2_level _v3_steps _v4_rows)) : (DoublingPathData _v1_diagonalParameter _v2_level) :=
  (PSigma.mk _v3_steps (PSigma.mk _v4_rows _v5_prefix))

def doublingRecipeDataAtOrder (_v1_order : rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v2_largeOrder :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    (PSigma.fst _v1_order))) : (PSigma (fun (_v3_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v4_rows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (ScheduleData.RecipeRowsValidAtOrder _v1_order
    _v3_steps _v4_rows))))) :=
  ((fun (_v7_stepsAndEvidence : (PSigma (fun (_v5_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v6_rows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (DoublingPath.DoublingPathPrefix (PSigma.fst _v1_order)
    (PSigma.fst _v1_order) _v5_steps _v6_rows)))))) => ((fun (_v9_rowsAndEvidence : (PSigma (fun (_v8_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v7_stepsAndEvidence)))) =>
    (DoublingPath.DoublingPathPrefix (PSigma.fst _v1_order) (PSigma.fst _v1_order) (PSigma.fst _v7_stepsAndEvidence) _v8_rows))))
    => (PSigma.mk (PSigma.fst _v7_stepsAndEvidence) (PSigma.mk (PSigma.fst _v9_rowsAndEvidence) (And.intro (And.left (PSigma.snd
    _v9_rowsAndEvidence)) (And.intro (And.left (And.right (PSigma.snd _v9_rowsAndEvidence))) (And.intro (And.left (And.right
    (And.right (PSigma.snd _v9_rowsAndEvidence)))) (And.intro (And.left (And.right (And.right (And.right (PSigma.snd
    _v9_rowsAndEvidence))))) (And.intro (And.left (And.right (And.right (And.right (And.right (PSigma.snd
    _v9_rowsAndEvidence)))))) (And.intro (And.left (And.right (And.right (And.right (And.right (And.right (PSigma.snd
    _v9_rowsAndEvidence))))))) (And.intro (And.left (And.right (And.right (And.right (And.right (And.right (And.right (PSigma.snd
    _v9_rowsAndEvidence)))))))) (DoublingPath.doubling_bernoulli_gain (PSigma.fst _v1_order) (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v9_rowsAndEvidence) (ScheduleData.finalPosition (PSigma.fst _v7_stepsAndEvidence)))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v9_rowsAndEvidence) (ScheduleData.finalPosition (PSigma.fst _v7_stepsAndEvidence))))))
    _v2_largeOrder (And.right (And.right (And.right (And.right (And.right (And.right (And.right (PSigma.snd
    _v9_rowsAndEvidence))))))))))))))))))) (PSigma.snd _v7_stepsAndEvidence)))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (DoublingPathData (PSigma.fst _v1_order) _v10_index)) (DoublingPath.doublingInitialPathData (PSigma.fst _v1_order)
    _v2_largeOrder) (fun (_v11_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_induction : (PSigma (fun
    (_v12_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v13_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_steps))) => (DoublingPath.DoublingPathPrefix (PSigma.fst
    _v1_order) _v11_previous _v12_steps _v13_rows)))))) => ((fun (_v17_stepsAndEvidence : (PSigma (fun (_v15_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v16_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_steps))) => (DoublingPath.DoublingPathPrefix (PSigma.fst
    _v1_order) _v11_previous _v15_steps _v16_rows)))))) => ((fun (_v19_rowsAndEvidence : (PSigma (fun (_v18_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v17_stepsAndEvidence)))) =>
    (DoublingPath.DoublingPathPrefix (PSigma.fst _v1_order) _v11_previous (PSigma.fst _v17_stepsAndEvidence) _v18_rows)))) =>
    ((fun (_v24_extendedStepsAndEvidence : (PSigma (fun (_v20_extendedSteps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (PSigma (fun (_v21_extendedRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_extendedSteps))) => (And (DoublingPath.DoublingPathPrefix
    (PSigma.fst _v1_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous) _v20_extendedSteps
    _v21_extendedRows) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (PSigma.fst _v17_stepsAndEvidence)
    _v20_extendedSteps) ((∀ (_v22_oldPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v17_stepsAndEvidence)))), ((∀ (_v23_newPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v20_extendedSteps))), ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v17_stepsAndEvidence)) _v22_oldPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v20_extendedSteps) _v23_newPosition)) → (((PSigma.fst _v19_rowsAndEvidence) _v22_oldPosition) = (_v21_extendedRows
    _v23_newPosition))) : Prop)) : Prop)) : Prop)))))))) => ((fun (_v28_extendedRowsAndEvidence : (PSigma (fun (_v25_extendedRows
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v24_extendedStepsAndEvidence)))) => (And
    (DoublingPath.DoublingPathPrefix (PSigma.fst _v1_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous)
    (PSigma.fst _v24_extendedStepsAndEvidence) _v25_extendedRows) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (PSigma.fst _v17_stepsAndEvidence) (PSigma.fst _v24_extendedStepsAndEvidence)) ((∀ (_v26_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v17_stepsAndEvidence)))), ((∀ (_v27_newPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v24_extendedStepsAndEvidence)))),
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v17_stepsAndEvidence)) _v26_oldPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v24_extendedStepsAndEvidence)) _v27_newPosition)) →
    (((PSigma.fst _v19_rowsAndEvidence) _v26_oldPosition) = (_v25_extendedRows _v27_newPosition))) : Prop)) : Prop)) : Prop))))))
    => (assembleDoublingPathData (PSigma.fst _v1_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous)
    (PSigma.fst _v24_extendedStepsAndEvidence) (PSigma.fst _v28_extendedRowsAndEvidence) (And.left (PSigma.snd
    _v28_extendedRowsAndEvidence)))) (PSigma.snd _v24_extendedStepsAndEvidence))) (DoublingPath.appendDiagonalDoublingData
    (PSigma.fst _v1_order) _v11_previous (PSigma.fst _v17_stepsAndEvidence) _v2_largeOrder (PSigma.fst _v19_rowsAndEvidence)
    (PSigma.snd _v19_rowsAndEvidence)))) (PSigma.snd _v17_stepsAndEvidence))) _v14_induction))) (PSigma.fst _v1_order)))

def doublingRecipeData (_v1_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_precision)) : (PSigma (fun (_v3_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v4_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (ScheduleData.RecipeRowsValid _v1_precision _v3_steps
    _v4_rows))))) :=
  (doublingRecipeDataAtOrder (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.certificateOrder _v1_precision)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameterAtLeastSixteen _v1_precision _v2_positivePrecision))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction

end
