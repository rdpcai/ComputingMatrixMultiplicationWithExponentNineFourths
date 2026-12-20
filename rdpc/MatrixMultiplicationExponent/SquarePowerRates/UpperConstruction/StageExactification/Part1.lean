import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.FiniteData.Division
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CapacityArithmetic
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.PackedEndpoints
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.PackedEndpoints.SquarePowers
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.PowerRestriction
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification

theorem aWidthWithTwoDigitsHasAnExplicitPositivePredecessor (_v1_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_twoAvailable : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_width)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pred _v1_width) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v1_width)))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_natural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v4_twoAvailable : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_natural)), ((rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v3_natural) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v3_natural)))))) (fun (_v5_twoAtZero :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.pred
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.successor_notBelow
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_twoAtZero)))) (fun (_v6_preceding :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_induction : (∀ (_v7_twoAvailable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_preceding)), ((rdpc.MatrixMultiplicationExponent.FiniteData.pred _v6_preceding) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v6_preceding)))))) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_natural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v10_twoAvailable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_natural))), ((rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_natural)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_natural))))))) (fun (_v11_twoAtOne :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.successor_notBelow
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v11_twoAtOne)))) (fun (_v12_preceding :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_induction : (∀ (_v13_twoAvailable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_preceding))), ((rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_preceding)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_preceding))))))) => (fun (_v15_twoAvailable : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_preceding)))) => rfl))) _v6_preceding))) _v1_width)
    _v2_twoAvailable)

theorem deltaAtConvolutionDegrees (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_carrier)) (_v3_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) (_v5_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_width)) : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v5_second) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v4_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v5_second))) :=
  (xmlSumRec% ((fun (_v10_decision : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v4_first)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v5_second)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v4_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v5_second)) → False) : Prop)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v5_second) = (xmlSumElim%
    ((fun (_v11_matchDegree : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v4_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring))) ((fun (_v12_missDegree :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v4_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v5_second)) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))) (_v10_decision)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_width _v4_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v5_second))) ((fun (_v6_matchDegree :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v4_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v5_second))) => ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_carrier _v2_ring _v3_width _v4_first _v5_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v3_width _v4_first _v5_second _v6_matchDegree)))) ((fun
    (_v7_missDegree : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v4_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v5_second)) → False) : Prop)) => ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_carrier _v2_ring _v3_width _v4_first _v5_second)) (fun
    (_v8_sameOrdinal : (_v4_first = _v5_second)) => (_v7_missDegree (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_width) _v4_first (fun (_v9_changed : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v4_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_width _v9_changed))) rfl _v5_second _v8_sameOrdinal)))))))

theorem evaluateReserveConvolutionOutput (_v1_carrier : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_carrier)) (_v3_predecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) (_v5_secondDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)))
    (_v6_point : _v1_carrier) (_v7_scale : _v1_carrier) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_predecessor _v3_predecessor)) (fun (_v8_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v8_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v8_entry))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_carrier _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree))))) :=
  (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)))) (fun (_v9_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_predecessor _v3_predecessor)) (fun (_v10_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v10_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v10_entry))))) _v9_changed)) (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring _v7_scale (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree)))))))) (fun (_v11_changed : _v1_carrier) => (@Eq _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (fun (_v12_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v12_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v12_entry))))) _v11_changed)) (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_predecessor _v3_predecessor)) (fun (_v13_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v13_entry)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))) _v13_entry)))) (fun (_v14_changed : _v1_carrier) => (@Eq _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (fun (_v15_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v15_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v15_entry))))) _v14_changed)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_predecessor _v3_predecessor)) (fun (_v16_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v16_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v16_entry)))) (fun (_v17_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v17_entry)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))) _v17_entry))) (fun (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v18_index)) (fun (_v19_changed : _v1_carrier) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v18_index)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v18_index))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v18_index))) _v19_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))) _v18_index) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))) _v18_index) (fun (_v20_changed : _v1_carrier) => (@Eq _v1_carrier _v20_changed
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))) _v18_index))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v18_index)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v18_index)) (fun (_v21_changed : _v1_carrier) => (@Eq _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))) _v18_index) _v21_changed)) (deltaAtConvolutionDegrees _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))) _v18_index)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v18_index)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree)))))) (fun (_v22_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    _v1_carrier (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) _v18_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    _v22_changed (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v18_index)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    _v7_scale (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree)))))))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.sum_weightedDelta _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_predecessor _v3_predecessor)) (fun (_v23_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v23_entry))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree)))))) (fun (_v24_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point _v24_changed)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) _v3_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v5_secondDegree) _v3_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_carrier _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)))) (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring
    _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree))) (fun (_v25_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring _v7_scale (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v7_scale _v25_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_carrier _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v4_firstDegree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v5_secondDegree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_add _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v4_firstDegree) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v5_secondDegree))))

theorem evaluateReserveConvolution (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_carrier)) (_v3_predecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_leftCoefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor))) (_v5_rightCoefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) (_v6_point : _v1_carrier) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v7_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v4_leftCoefficients _v7_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v7_entry))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v8_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v8_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v8_entry)))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v9_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v10_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (fun (_v11_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v9_entry) (_v5_rightCoefficients _v10_entry))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v11_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v9_entry)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v10_entry)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v11_entry)))))))))) :=
  (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v12_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v12_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v12_entry)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v13_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v13_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v13_entry)))))))) (fun (_v14_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v15_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v4_leftCoefficients _v15_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v15_entry))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v16_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v16_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v16_entry)))))) _v14_changed)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v17_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v4_leftCoefficients _v17_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v17_entry)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v18_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v18_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v18_entry)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v19_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v20_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (fun (_v21_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v19_entry) (_v5_rightCoefficients _v20_entry))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v21_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_entry)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v20_entry)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v21_entry)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v22_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v22_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v22_entry)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v23_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v23_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v23_entry))))))) (fun (_v24_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v25_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (fun (_v26_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v24_entry) (_v5_rightCoefficients _v25_entry))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v26_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v24_entry)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v25_entry)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v26_entry)))))))) (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v28_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v27_index)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v28_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v28_entry)))))) (fun (_v29_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v4_leftCoefficients
    _v27_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v27_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v30_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v30_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v30_entry)))))) _v29_changed)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v27_index))) (fun (_v31_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v31_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v31_entry))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v32_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (fun (_v33_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index) (_v5_rightCoefficients _v32_entry))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v33_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v27_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v32_entry)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v33_entry)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v34_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v27_index)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v34_entry)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v34_entry))))) (fun (_v35_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (fun (_v36_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index) (_v5_rightCoefficients _v35_entry))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v36_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v27_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v35_entry)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v36_entry)))))) (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (fun (_v38_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index) (_v5_rightCoefficients _v37_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v38_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v27_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v37_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v38_entry))))) (fun (_v39_changed :
    _v1_carrier) => (@Eq _v1_carrier _v39_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (fun (_v40_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index) (_v5_rightCoefficients _v37_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v40_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v27_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v37_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v40_entry))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring _v6_point (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v27_index)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v37_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v37_index)))) (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index)
    (_v5_rightCoefficients _v37_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v27_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v37_index)))) (fun (_v41_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_predecessor _v3_predecessor)) (fun (_v42_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index) (_v5_rightCoefficients _v37_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v42_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v27_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v37_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v42_entry))))) _v41_changed))
    (evaluateReserveConvolutionOutput _v1_carrier _v2_ring _v3_predecessor _v27_index _v37_index _v6_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index)
    (_v5_rightCoefficients _v37_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v27_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (_v5_rightCoefficients _v37_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v37_index)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.mul_middle_exchange
    _v1_carrier _v2_ring (_v4_leftCoefficients _v27_index) (_v5_rightCoefficients _v37_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v27_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring _v6_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v37_index)))))))))))

theorem reserveDeltaSymmetric (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_carrier)) (_v3_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) (_v5_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_width)) : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v5_second) =
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first)) :=
  (Or.elim (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v3_width _v4_first _v5_second) (fun (_v6_matchDegree
    : (_v4_first = _v5_second)) => (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring) (fun (_v7_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_carrier _v2_ring _v3_width _v4_first _v5_second) _v7_changed)) ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_carrier _v2_ring _v3_width _v4_first _v5_second))
    _v6_matchDegree) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first)
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second
    _v4_first) (fun (_v8_changed : _v1_carrier) => (@Eq _v1_carrier _v8_changed
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring) ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_carrier _v2_ring _v3_width _v5_second _v4_first)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width) _v4_first (fun (_v9_changed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_width) _v9_changed _v4_first)) rfl _v5_second _v6_matchDegree))))) (fun (_v10_missDegree : (((_v4_first = _v5_second) →
    False) : Prop)) => (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring) (fun
    (_v11_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    _v3_width _v4_first _v5_second) _v11_changed)) ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec
    _v1_carrier _v2_ring _v3_width _v4_first _v5_second)) _v10_missDegree) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_carrier _v2_ring _v3_width _v5_second _v4_first) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first) (fun
    (_v12_changed : _v1_carrier) => (@Eq _v1_carrier _v12_changed (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_carrier _v2_ring _v3_width _v5_second _v4_first))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier
    _v2_ring) ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_carrier _v2_ring _v3_width _v5_second
    _v4_first)) (fun (_v13_matchDegree : (_v5_second = _v4_first)) => (_v10_missDegree (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width) _v5_second (fun (_v14_changed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_width) _v14_changed _v5_second)) rfl _v4_first _v13_matchDegree))))))))

theorem reserveCardinal (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_carrier))
    (_v3_predecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor))) (_v5_evaluationRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) (_v10_cardinal : ((∀
    (_v6_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor))), ((∀ (_v7_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v8_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v9_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v9_coefficient _v6_coordinate)) _v8_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_carrier _v2_ring (_v4_nodes _v7_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v8_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v6_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v7_coordinate)))) : Prop)) : Prop)) (_v11_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) (_v12_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v13_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v14_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v14_entry _v11_first)) _v13_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v12_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v13_entry))))) =
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v12_output _v11_first)) :=
  (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v11_first _v12_output) (fun (_v15_changed :
    _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v16_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v17_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v17_entry _v11_first)) _v16_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v12_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v16_entry))))) _v15_changed)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v11_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v12_output)) (fun (_v18_changed : _v1_carrier) => (@Eq _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v19_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v20_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v20_entry _v11_first)) _v19_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v12_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_entry))))) _v18_changed)) (_v10_cardinal
    _v11_first _v12_output) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v11_first _v12_output) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v11_first _v12_output) (fun (_v21_changed :
    _v1_carrier) => (@Eq _v1_carrier _v21_changed (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v11_first _v12_output))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v11_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v12_output)) (deltaAtConvolutionDegrees _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v11_first _v12_output)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v12_output _v11_first) (reserveDeltaSymmetric
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v11_first _v12_output))

theorem rotateReserveDeltas (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_carrier)) (_v3_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) (_v5_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_width)) (_v6_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v5_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v6_output)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first))) :=
  (Or.elim (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v3_width _v4_first _v5_second) (fun (_v7_same :
    (_v4_first = _v5_second)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width) _v4_first (fun
    (_v8_changed : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v8_changed)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v6_output)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v8_changed _v6_output)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v8_changed _v4_first))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v4_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v6_output)) _v5_second
    _v7_same)) (fun (_v9_different : (((_v4_first = _v5_second) → False) : Prop)) => (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)) (fun
    (_v10_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v5_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v6_output)) _v10_changed))
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring) (fun (_v11_changed :
    _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v5_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v6_output)) _v11_changed))
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v6_output)) (fun
    (_v12_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v5_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v6_output)) _v12_changed))
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first
    _v5_second) (fun (_v13_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first
    _v5_second) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v6_output))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v13_changed
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v6_output)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring) ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_carrier _v2_ring _v3_width _v4_first _v5_second))
    _v9_different)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v4_first _v6_output)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)) (@Eq.ndrec
    _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)) (fun
    (_v14_changed : _v1_carrier) => (@Eq _v1_carrier _v14_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)) (fun
    (_v15_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)) _v15_changed))
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second
    _v4_first) (fun (_v16_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second
    _v4_first) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v16_changed
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring) ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_carrier _v2_ring _v3_width _v5_second _v4_first)) (fun
    (_v17_same : (_v5_second = _v4_first)) => (_v9_different (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_width) _v5_second (fun (_v18_changed : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width) _v18_changed _v5_second)) rfl _v4_first _v17_same)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v4_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v3_width _v5_second _v6_output)))))

def interpolationDiagonal (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_carrier))
    (_v3_predecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor))) (_v5_evaluationRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) (_v10_cardinal : ((∀
    (_v6_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor))), ((∀ (_v7_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v8_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v9_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v9_coefficient _v6_coordinate)) _v8_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_carrier _v2_ring (_v4_nodes _v7_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v8_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v6_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v7_coordinate)))) : Prop)) : Prop)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) :=
  (PSigma.mk (fun (_v11_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) => (fun (_v12_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v12_entry _v11_entry))) (PSigma.mk (fun (_v13_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) => (fun (_v14_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v14_entry _v13_entry))) (PSigma.mk (fun (_v15_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) => (fun (_v16_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring (_v4_nodes _v15_entry)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v16_entry)))) (fun (_v17_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (fun (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor))) => (fun (_v19_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) => (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v20_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v21_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v21_entry _v17_first)) _v20_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v20_entry)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v22_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v23_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v23_entry _v18_second)) _v22_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v22_entry)))))) (fun (_v24_changed : _v1_carrier) =>
    (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v17_first _v18_second _v19_output) _v24_changed))
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v18_second)) (fun (_v25_changed :
    _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v17_first _v18_second _v19_output) _v25_changed))
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v17_first _v18_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v17_first _v19_output)) (fun (_v26_changed :
    _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v17_first _v18_second _v19_output) _v26_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v17_first _v18_second _v19_output)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v18_second)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v18_second)) (fun (_v27_changed :
    _v1_carrier) => (@Eq _v1_carrier _v27_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v18_second)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v17_first _v18_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v17_first _v19_output)) (rotateReserveDeltas
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first
    _v18_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v28_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v29_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v29_entry _v17_first)) _v28_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v28_entry)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v30_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v31_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v31_entry _v18_second)) _v30_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v30_entry)))))) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v32_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v33_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v33_entry _v17_first)) _v32_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v32_entry)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v34_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v35_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v35_entry _v18_second)) _v34_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v34_entry)))))) (fun (_v36_changed : _v1_carrier) =>
    (@Eq _v1_carrier _v36_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v37_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v38_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v38_entry _v17_first)) _v37_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v37_entry)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v39_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v40_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v40_entry _v18_second)) _v39_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v39_entry)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v18_second)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v41_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v42_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v42_entry _v18_second)) _v41_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v41_entry)))))) (fun (_v43_changed : _v1_carrier) =>
    (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v44_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v45_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v45_entry _v17_first)) _v44_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v44_entry)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v46_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v47_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v47_entry _v18_second)) _v46_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v46_entry)))))) _v43_changed)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v48_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v49_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v49_entry _v17_first)) _v48_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v48_entry))))) (fun (_v50_changed : _v1_carrier) =>
    (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v51_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v52_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v52_entry _v17_first)) _v51_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v51_entry)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v53_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v54_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v54_entry _v18_second)) _v53_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v53_entry))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v50_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v55_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v56_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v56_entry _v18_second)) _v55_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v55_entry)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first) (reserveCardinal _v1_carrier
    _v2_ring _v3_predecessor _v4_nodes _v5_evaluationRows _v10_cardinal _v17_first _v19_output))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v18_second)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v57_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v58_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v58_entry _v18_second)) _v57_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v57_entry))))) (fun (_v59_changed : _v1_carrier) =>
    (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v60_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v61_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v61_entry _v18_second)) _v60_entry) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier
    _v2_ring (_v4_nodes _v19_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v60_entry))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v17_first) _v59_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v19_output _v18_second) (reserveCardinal _v1_carrier
    _v2_ring _v3_predecessor _v4_nodes _v5_evaluationRows _v10_cardinal _v18_second _v19_output)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v62_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) (fun (_v63_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)) (fun (_v64_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor
    _v3_predecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring ((fun (_v65_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) => (_v5_evaluationRows _v65_entry _v17_first))
    _v62_entry) ((fun (_v66_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) => (_v5_evaluationRows _v66_entry _v18_second))
    _v63_entry)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring (_v4_nodes _v19_output)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v64_entry)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor) _v62_entry)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    _v63_entry)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_predecessor _v3_predecessor)) _v64_entry)))))))))
    (evaluateReserveConvolution _v1_carrier _v2_ring _v3_predecessor (fun (_v67_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) =>
    (_v5_evaluationRows _v67_entry _v17_first)) (fun (_v68_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) => (_v5_evaluationRows _v68_entry _v18_second))
    (_v4_nodes _v19_output)))))))))

theorem reserveWidthFitsSeedAtOrder (_v1_order : rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v1_order)))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth
    _v1_order) (fun (_v2_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order)) _v2_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order))) (fun (_v3_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_changed (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth
    _v1_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v1_order) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    _v1_order) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.snd
    _v1_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v1_order)) (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v1_order))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v1_order))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v1_order)))
    (fun (_v4_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v4_changed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v1_order))))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v1_order)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidthPredecessorAtOrder _v1_order)))

theorem sixDigitCardinality (_v1_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width) _v1_width)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width)
    _v1_width)) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v2_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width) _v1_width)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width)
    _v1_width)) _v2_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width)
    _v1_width)) (fun (_v3_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width)
    _v1_width) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width
    _v1_width) _v1_width)) _v3_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width)
    _v1_width) (fun (_v4_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width)
    _v1_width) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width
    _v1_width) _v1_width)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width)
    _v1_width)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_width (fun (_v5_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width)
    _v1_width) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_changed
    _v1_width) _v1_width))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_width)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_width) (fun
    (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v6_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_width))) rfl _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v1_width)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width) _v1_width) (fun (_v7_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width)
    _v1_width)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v7_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_width (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_width _v1_width)
    _v1_width) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_changed
    _v1_width) _v1_width))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_width)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_width) (fun
    (_v9_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v9_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_width))) rfl _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v1_width))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_width (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun
    (_v10_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v10_changed (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerPowerAdd _v1_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))

def joinPackedDiagonalFactorsAtTheExactProductDimension (_v1_carrier : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_carrier)) (_v3_leftDimension :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rightDimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) :=
  ((fun (_v9_classifyExactDiagonalCoefficient : (∀ (_v5_dimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v6_indexX : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_dimension)), (∀ (_v7_indexY :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_dimension)), (∀ (_v8_indexZ :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_dimension)), (Or (And (_v6_indexX = _v7_indexY) (_v6_indexX =
    _v8_indexZ)) (And (((And (_v6_indexX = _v7_indexY) (_v6_indexX = _v8_indexZ)) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v5_dimension) _v6_indexX _v7_indexY
    _v8_indexZ) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))))))))) =>
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) (fun
    (_v10_packedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => _v10_packedCoordinate) (fun (_v11_packedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension))) => _v11_packedCoordinate) (fun (_v12_packedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension))) => _v12_packedCoordinate) (fun (_v13_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) => (fun (_v14_secondCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension))) => (fun (_v15_thirdCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) => (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorData.repCoefficient _v1_carrier
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate) (fun
    (_v16_transport : _v1_carrier) => (@Eq _v1_carrier _v16_transport (rdpc.MatrixMultiplicationExponent.TensorData.repCoefficient
    _v1_carrier (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorData.repCoefficient _v1_carrier
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate
    _v14_secondCoordinate _v15_thirdCoordinate) ((fun (_v17_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) => (fun (_v18_secondCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension))) => (fun (_v19_thirdCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) => ((fun (_v26_typedProof :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v20_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v21_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v22_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v23_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v24_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v25_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) =
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate))) => _v26_typedProof) (Or.elim (_v9_classifyExactDiagonalCoefficient
    _v3_leftDimension (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v27_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v28_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v29_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) (fun (_v34_leftDiagonal :
    (And ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v30_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v31_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v32_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v33_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))))) => (Or.elim
    (_v9_classifyExactDiagonalCoefficient _v4_rightDimension (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (PSigma (fun (_v35_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v36_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v37_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) (fun (_v42_rightDiagonal :
    (And ((PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v38_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) = (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v39_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))) ((PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v40_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) = (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v41_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))))) => (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring) (fun (_v43_replaceCoordinate : _v1_carrier) => (@Eq
    _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v44_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v45_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v46_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v47_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v48_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v49_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) _v43_replaceCoordinate))
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)) (fun (_v50_replaceCoordinate : _v1_carrier) =>
    (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v51_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v52_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v53_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v54_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v55_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v56_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) _v50_replaceCoordinate))
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v57_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v58_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v59_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) (fun
    (_v60_replaceCoordinate : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v61_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v62_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v63_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v64_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v65_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v66_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) _v60_replaceCoordinate))
    (@Eq.ndrec _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension)
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v67_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v68_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v69_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) (fun
    (_v70_replaceCoordinate : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v71_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v72_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v73_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v74_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v75_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v76_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v70_replaceCoordinate
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v77_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v78_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v79_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring) (@Eq.ndrec _v1_carrier (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v80_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v81_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (fun (_v82_replaceCoordinate : _v1_carrier) =>
    (@Eq _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension)
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v83_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v84_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v85_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) _v82_replaceCoordinate))
    (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v86_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v87_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))) (fun
    (_v88_replaceCoordinate : Bool) => (@Eq _v1_carrier (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v89_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v90_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v91_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v92_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (XMLPrimitives.ifThenElse _v88_replaceCoordinate
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v93_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v94_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v95_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v96_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)))) (And.left
    _v34_leftDiagonal))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v97_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v98_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) (fun
    (_v99_replaceCoordinate : Bool) => (@Eq _v1_carrier (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v100_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v101_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (XMLPrimitives.ifThenElse _v99_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v102_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v103_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) (And.right
    _v34_leftDiagonal))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)) (@Eq.ndrec _v1_carrier
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v104_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v105_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v106_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) (fun
    (_v107_replaceCoordinate : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v108_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v109_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v110_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_carrier _v2_ring) _v107_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier
    _v2_ring) (@Eq.ndrec _v1_carrier (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v4_rightDimension (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v111_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v112_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (fun (_v113_replaceCoordinate : _v1_carrier) =>
    (@Eq _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension)
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v114_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v115_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v116_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) _v113_replaceCoordinate))
    (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v117_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v118_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))) (fun
    (_v119_replaceCoordinate : Bool) => (@Eq _v1_carrier (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v120_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v121_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v122_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v123_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (XMLPrimitives.ifThenElse _v119_replaceCoordinate
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v124_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v125_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v126_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v127_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)))) (And.left
    _v42_rightDiagonal))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v128_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v129_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) (fun
    (_v130_replaceCoordinate : Bool) => (@Eq _v1_carrier (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v131_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v132_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (XMLPrimitives.ifThenElse _v130_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v133_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v134_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) (And.right
    _v42_rightDiagonal)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate) (@Eq.ndrec _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    _v17_firstCoordinate _v18_secondCoordinate _v19_thirdCoordinate) (fun (_v135_replaceCoordinate : _v1_carrier) => (@Eq
    _v1_carrier _v135_replaceCoordinate ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (@Eq.ndrec _v1_carrier (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v17_firstCoordinate
    _v19_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (fun (_v136_replaceCoordinate : _v1_carrier) =>
    (@Eq _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate) _v136_replaceCoordinate)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension) _v17_firstCoordinate _v18_secondCoordinate) (fun (_v137_replaceCoordinate : Bool) => (@Eq _v1_carrier
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v17_firstCoordinate
    _v18_secondCoordinate) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v17_firstCoordinate
    _v19_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (XMLPrimitives.ifThenElse _v137_replaceCoordinate
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v17_firstCoordinate
    _v19_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension) _v17_firstCoordinate _v18_secondCoordinate)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v138_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v139_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (fun
    (_v140_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v140_replaceCoordinate)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v141_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v142_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (fun
    (_v143_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v143_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v144_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v145_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)))) rfl _v17_firstCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt (PSigma (fun (_v146_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) _v18_secondCoordinate
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun
    (_v147_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v148_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (fun
    (_v149_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v150_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v151_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) _v149_replaceCoordinate))
    (@Eq.ndrec (PSigma (fun (_v152_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (PSigma (fun (_v153_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate) (fun
    (_v155_replaceCoordinate : (PSigma (fun (_v154_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v156_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v157_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v158_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v155_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v159_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate) (@Eq.ndrec (PSigma (fun
    (_v160_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v161_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v162_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate))) (fun
    (_v164_replaceCoordinate : (PSigma (fun (_v163_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => (@Eq (PSigma (fun
    (_v160_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v165_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v166_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate))) _v164_replaceCoordinate))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v167_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (fun
    (_v168_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (@Eq (PSigma (fun
    (_v160_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v170_typedPackedCoordinate : (PSigma (fun
    (_v169_packedFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v170_typedPackedCoordinate) (PSigma.mk
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v171_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v172_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)))) ((fun
    (_v174_typedPackedCoordinate : (PSigma (fun (_v173_packedFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) =>
    _v174_typedPackedCoordinate) (PSigma.mk _v168_replaceCoordinate (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v175_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)))))) rfl (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v176_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (And.left
    _v34_leftDiagonal)) (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v177_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v178_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v179_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (fun
    (_v180_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)) => (@Eq (PSigma (fun
    (_v160_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v182_typedPackedCoordinate : (PSigma (fun
    (_v181_packedFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v182_typedPackedCoordinate) (PSigma.mk
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v183_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v184_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)))) ((fun
    (_v186_typedPackedCoordinate : (PSigma (fun (_v185_packedFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) =>
    _v186_typedPackedCoordinate) (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v187_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))
    _v180_replaceCoordinate)))) rfl (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v188_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))
    (And.left _v42_rightDiagonal)))) _v18_secondCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt (PSigma
    (fun (_v189_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension) _v17_firstCoordinate _v19_thirdCoordinate) (fun (_v190_replaceCoordinate : Bool) => (@Eq _v1_carrier
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v17_firstCoordinate
    _v19_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (XMLPrimitives.ifThenElse _v190_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension) _v17_firstCoordinate _v19_thirdCoordinate)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v191_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v192_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (fun
    (_v193_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v193_replaceCoordinate)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v194_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v195_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (fun
    (_v196_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v196_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v197_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v198_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)))) rfl _v17_firstCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt (PSigma (fun (_v199_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) _v19_thirdCoordinate
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun
    (_v200_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v201_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)) (fun
    (_v202_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v203_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v204_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) _v202_replaceCoordinate))
    (@Eq.ndrec (PSigma (fun (_v205_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (PSigma (fun (_v206_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate) (fun
    (_v208_replaceCoordinate : (PSigma (fun (_v207_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v209_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v210_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v211_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v208_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v212_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate) (@Eq.ndrec (PSigma (fun
    (_v213_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v214_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v215_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate))) (fun
    (_v217_replaceCoordinate : (PSigma (fun (_v216_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => (@Eq (PSigma (fun
    (_v213_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v218_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v219_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate))) _v217_replaceCoordinate))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v220_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (fun
    (_v221_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (@Eq (PSigma (fun
    (_v213_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v223_typedPackedCoordinate : (PSigma (fun
    (_v222_packedFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v223_typedPackedCoordinate) (PSigma.mk
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v224_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v225_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)))) ((fun
    (_v227_typedPackedCoordinate : (PSigma (fun (_v226_packedFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) =>
    _v227_typedPackedCoordinate) (PSigma.mk _v221_replaceCoordinate (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v228_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)))))) rfl (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v229_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)) (And.right
    _v34_leftDiagonal)) (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v230_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v231_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v232_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (fun
    (_v233_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)) => (@Eq (PSigma (fun
    (_v213_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v235_typedPackedCoordinate : (PSigma (fun
    (_v234_packedFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v235_typedPackedCoordinate) (PSigma.mk
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v236_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v237_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)))) ((fun
    (_v239_typedPackedCoordinate : (PSigma (fun (_v238_packedFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) =>
    _v239_typedPackedCoordinate) (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v240_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))
    _v233_replaceCoordinate)))) rfl (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v241_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))
    (And.right _v42_rightDiagonal)))) _v19_thirdCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt (PSigma
    (fun (_v242_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))))))))
    (fun (_v250_rightOffDiagonal : (And (((And ((PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v243_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) =
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v244_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))) ((PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v245_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) = (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v246_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v247_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v248_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v249_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) => ((fun (_v257_typedProof :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v251_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v252_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v253_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v254_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v255_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v256_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) =
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate))) => _v257_typedProof) (Or.elim (_v9_classifyExactDiagonalCoefficient
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate) (fun (_v258_fullDiagonal : (And (_v17_firstCoordinate = _v18_secondCoordinate)
    (_v17_firstCoordinate = _v19_thirdCoordinate))) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension)
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v259_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v260_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v261_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v262_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v263_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v264_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) =
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate)) ((And.left _v250_rightOffDiagonal) (And.intro (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension)) _v17_firstCoordinate (fun (_v265_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) => ((PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v266_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) = (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v267_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v265_replaceCoordinate)))) rfl
    _v18_secondCoordinate (And.left _v258_fullDiagonal)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate (fun
    (_v268_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => ((PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v269_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) =
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v270_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v268_replaceCoordinate)))) rfl
    _v19_thirdCoordinate (And.right _v258_fullDiagonal)))))) (fun (_v271_fullOffDiagonal : (And (((And (_v17_firstCoordinate =
    _v18_secondCoordinate) (_v17_firstCoordinate = _v19_thirdCoordinate)) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))))
    => (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring) (fun
    (_v272_replaceCoordinate : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v273_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v274_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v275_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v276_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v277_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v278_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) _v272_replaceCoordinate))
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v279_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v280_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v281_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (fun (_v282_replaceCoordinate : _v1_carrier) =>
    (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v283_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v284_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v285_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v286_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v287_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v288_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) _v282_replaceCoordinate))
    (@Eq.ndrec _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension)
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v289_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v290_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v291_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) (fun
    (_v292_replaceCoordinate : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v293_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v294_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v295_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v296_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v297_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v298_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v299_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v300_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v301_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) _v292_replaceCoordinate)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring) (And.right _v250_rightOffDiagonal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v302_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v303_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v304_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate) (@Eq.ndrec _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    _v17_firstCoordinate _v18_secondCoordinate _v19_thirdCoordinate) (fun (_v305_replaceCoordinate : _v1_carrier) => (@Eq
    _v1_carrier _v305_replaceCoordinate ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)
    (And.right _v271_fullOffDiagonal))))))))) (fun (_v313_leftOffDiagonal : (And (((And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v306_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v307_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v308_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v309_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v310_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v311_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v312_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) => ((fun (_v320_typedProof :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v314_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v315_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v316_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v317_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v318_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v319_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) =
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate))) => _v320_typedProof) (Or.elim (_v9_classifyExactDiagonalCoefficient
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate) (fun (_v321_fullDiagonal : (And (_v17_firstCoordinate = _v18_secondCoordinate)
    (_v17_firstCoordinate = _v19_thirdCoordinate))) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_carrier _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension)
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v322_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v323_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v324_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v325_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v326_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v327_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) =
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate)) ((And.left _v313_leftOffDiagonal) (And.intro (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension)) _v17_firstCoordinate (fun (_v328_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) => ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v329_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v330_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v328_replaceCoordinate)))) rfl
    _v18_secondCoordinate (And.left _v321_fullDiagonal)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate (fun
    (_v331_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v332_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) =
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v333_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v331_replaceCoordinate)))) rfl
    _v19_thirdCoordinate (And.right _v321_fullDiagonal)))))) (fun (_v334_fullOffDiagonal : (And (((And (_v17_firstCoordinate =
    _v18_secondCoordinate) (_v17_firstCoordinate = _v19_thirdCoordinate)) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))))
    => (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring) (fun
    (_v335_replaceCoordinate : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v336_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v337_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v338_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v339_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v340_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v341_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) _v335_replaceCoordinate))
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v342_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v343_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v344_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) (fun
    (_v345_replaceCoordinate : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v346_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v347_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v348_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v349_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v350_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v351_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))) _v345_replaceCoordinate))
    (@Eq.ndrec _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension)
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v352_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v353_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v354_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))) (fun
    (_v355_replaceCoordinate : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v356_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v357_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v358_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v359_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v360_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v361_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring _v355_replaceCoordinate
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v362_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v363_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v364_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring) (And.right _v313_leftOffDiagonal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_carrier _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v365_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v17_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v366_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v18_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v367_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v19_thirdCoordinate)))))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate) (@Eq.ndrec _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    _v17_firstCoordinate _v18_secondCoordinate _v19_thirdCoordinate) (fun (_v368_replaceCoordinate : _v1_carrier) => (@Eq
    _v1_carrier _v368_replaceCoordinate ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v17_firstCoordinate
    _v18_secondCoordinate _v19_thirdCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)
    (And.right _v334_fullOffDiagonal)))))))))))) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate))))))) (fun
    (_v369_dimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v370_indexX :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v369_dimension)) => (fun (_v371_indexY :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v369_dimension)) => (fun (_v372_indexZ :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v369_dimension)) => ((fun (_v373_typedProof : (Or (And (_v370_indexX =
    _v371_indexY) (_v370_indexX = _v372_indexZ)) (And (((And (_v370_indexX = _v371_indexY) (_v370_indexX = _v372_indexZ)) → False)
    : Prop) (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v369_dimension) _v370_indexX
    _v371_indexY _v372_indexZ) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))))) =>
    _v373_typedProof) (Or.elim (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v369_dimension _v370_indexX
    _v371_indexY) (fun (_v374_middleIndexMatches : (_v370_indexX = _v371_indexY)) => (Or.elim
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v369_dimension _v370_indexX _v372_indexZ) (fun
    (_v375_lastIndexMatches : (_v370_indexX = _v372_indexZ)) => (@Or.inl (And (_v370_indexX = _v371_indexY) (_v370_indexX =
    _v372_indexZ)) (And (((And (_v370_indexX = _v371_indexY) (_v370_indexX = _v372_indexZ)) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v369_dimension) _v370_indexX _v371_indexY
    _v372_indexZ) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))) (And.intro
    _v374_middleIndexMatches _v375_lastIndexMatches))) (fun (_v376_lastIndexDiffers : (((_v370_indexX = _v372_indexZ) → False) :
    Prop)) => (@Or.inr (And (_v370_indexX = _v371_indexY) (_v370_indexX = _v372_indexZ)) (And (((And (_v370_indexX = _v371_indexY)
    (_v370_indexX = _v372_indexZ)) → False) : Prop) (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier
    _v2_ring _v369_dimension) _v370_indexX _v371_indexY _v372_indexZ) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_carrier _v2_ring))) (And.intro (fun (_v377_notDiagonal : (And (_v370_indexX = _v371_indexY) (_v370_indexX =
    _v372_indexZ))) => (_v376_lastIndexDiffers (And.right _v377_notDiagonal))) (@Eq.ndrec _v1_carrier (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v372_indexZ)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (fun (_v378_replaceCoordinate : _v1_carrier) =>
    (@Eq _v1_carrier ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v369_dimension)
    _v370_indexX _v371_indexY _v372_indexZ) _v378_replaceCoordinate)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v371_indexY) (fun
    (_v379_replaceCoordinate : Bool) => (@Eq _v1_carrier (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v371_indexY)
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX
    _v372_indexZ) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (XMLPrimitives.ifThenElse _v379_replaceCoordinate
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX
    _v372_indexZ) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v369_dimension _v370_indexX _v371_indexY))
    _v374_middleIndexMatches)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v372_indexZ) (fun
    (_v380_replaceCoordinate : Bool) => (@Eq _v1_carrier (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v372_indexZ)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) (XMLPrimitives.ifThenElse _v380_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl false ((@Bool.rec (fun
    (_v381_comparisonValue : Bool) => (∀ (_v382_argument : (((_v381_comparisonValue = true) → False) : Prop)),
    (_v381_comparisonValue = false))) (fun (_v383_zeroComparison : (((false = true) → False) : Prop)) => rfl) (fun
    (_v384_impossibleComparison : (((true = true) → False) : Prop)) => (@False.elim (true = false) (_v384_impossibleComparison
    rfl))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v372_indexZ)) (fun
    (_v385_wouldReadEqual : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v372_indexZ)
    = true)) => (_v376_lastIndexDiffers ((And.left (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v369_dimension
    _v370_indexX _v372_indexZ)) _v385_wouldReadEqual))))))))))) (fun (_v386_middleIndexDiffers : (((_v370_indexX = _v371_indexY) →
    False) : Prop)) => (@Or.inr (And (_v370_indexX = _v371_indexY) (_v370_indexX = _v372_indexZ)) (And (((And (_v370_indexX =
    _v371_indexY) (_v370_indexX = _v372_indexZ)) → False) : Prop) (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal
    _v1_carrier _v2_ring _v369_dimension) _v370_indexX _v371_indexY _v372_indexZ) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))) (And.intro (fun (_v387_notDiagonal : (And
    (_v370_indexX = _v371_indexY) (_v370_indexX = _v372_indexZ))) => (_v386_middleIndexDiffers (And.left _v387_notDiagonal)))
    (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v371_indexY) (fun
    (_v388_replaceCoordinate : Bool) => ((XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v369_dimension _v370_indexX _v371_indexY) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v372_indexZ)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)) = (XMLPrimitives.ifThenElse
    _v388_replaceCoordinate (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension
    _v370_indexX _v372_indexZ) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_carrier _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_carrier _v2_ring)))) rfl false ((@Bool.rec (fun
    (_v389_comparisonValue : Bool) => (∀ (_v390_argument : (((_v389_comparisonValue = true) → False) : Prop)),
    (_v389_comparisonValue = false))) (fun (_v391_zeroComparison : (((false = true) → False) : Prop)) => rfl) (fun
    (_v392_impossibleComparison : (((true = true) → False) : Prop)) => (@False.elim (true = false) (_v392_impossibleComparison
    rfl))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v371_indexY)) (fun
    (_v393_wouldReadEqual : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v369_dimension _v370_indexX _v371_indexY)
    = true)) => (_v386_middleIndexDiffers ((And.left (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec
    _v369_dimension _v370_indexX _v371_indexY)) _v393_wouldReadEqual)))))))))))))))

def joinThreeReserveDigits (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_carrier)) (_v3_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v3_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v3_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_width _v3_width)
    _v3_width))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v3_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v3_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_width _v3_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_width
    _v3_width) _v3_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v3_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_width _v3_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v3_width) (joinPackedDiagonalFactorsAtTheExactProductDimension _v1_carrier _v2_ring _v3_width _v3_width)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v3_width))) (joinPackedDiagonalFactorsAtTheExactProductDimension _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_width _v3_width) _v3_width))

def sixReserveDigits (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_carrier))
    (_v3_predecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstCycle :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width))) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedRow _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width _v4_width) _v4_width)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width _v4_width)
    _v4_width)))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedRow
    _v1_carrier _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v4_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v4_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width _v4_width) _v4_width)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width _v4_width)
    _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.midpointMapsSixPackedRowRestrictionsTogether
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedSecondCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedThirdCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedSecondCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedThirdCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v4_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v4_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width) _v5_firstCycle
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedSecondCycle
    _v1_carrier _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theActualTriplingRestrictionPermutesItsLastTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theActualTriplingRestrictionPermutesItsFirstTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) _v5_firstCycle))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_carrier
    _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (fun (_v6_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v6_entry) (fun (_v7_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v7_entry) (fun (_v8_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v8_entry) (fun (_v9_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v11_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v11_output _v9_first _v10_second)
    (fun (_v12_changed : _v1_carrier) => (@Eq _v1_carrier _v12_changed (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal
    _v1_carrier _v2_ring _v4_width _v11_output _v9_first _v10_second))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v9_first _v10_second _v11_output)
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v9_first _v10_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v9_first _v11_output)) (fun
    (_v13_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier
    _v2_ring _v4_width _v11_output _v9_first _v10_second) _v13_changed)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v11_output _v9_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v11_output _v10_second)) (fun
    (_v14_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier
    _v2_ring _v4_width _v11_output _v9_first _v10_second) _v14_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_carrier _v2_ring
    _v4_width _v11_output _v9_first _v10_second) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v9_first _v10_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v9_first _v11_output))
    (rotateReserveDeltas _v1_carrier _v2_ring _v4_width _v11_output _v9_first _v10_second))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v9_first _v10_second _v11_output)
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v9_first
    _v10_second _v11_output) (fun (_v15_changed : _v1_carrier) => (@Eq _v1_carrier _v15_changed
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v9_first _v10_second _v11_output)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v9_first _v10_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v9_first _v11_output))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_carrier _v2_ring
    _v4_width _v9_first _v10_second _v11_output)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedThirdCycle
    _v1_carrier _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theActualTriplingRestrictionPermutesItsFirstTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theActualTriplingRestrictionPermutesItsLastTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) _v5_firstCycle))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_carrier
    _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (fun (_v16_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v16_entry) (fun (_v17_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v17_entry) (fun (_v18_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v18_entry) (fun (_v19_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v20_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v21_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v20_second _v21_output)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v20_second _v19_first)) (fun
    (_v22_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier
    _v2_ring _v4_width _v19_first _v20_second _v21_output) _v22_changed)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v19_first _v20_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v19_first _v21_output)) (fun
    (_v23_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier
    _v2_ring _v4_width _v19_first _v20_second _v21_output) _v23_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_carrier _v2_ring
    _v4_width _v19_first _v20_second _v21_output) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v20_second _v21_output)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v20_second _v19_first))
    (rotateReserveDeltas _v1_carrier _v2_ring _v4_width _v19_first _v20_second _v21_output))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v20_second _v21_output _v19_first)
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v20_second
    _v21_output _v19_first) (fun (_v24_changed : _v1_carrier) => (@Eq _v1_carrier _v24_changed
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v20_second _v21_output
    _v19_first))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v20_second _v21_output)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v20_second _v19_first))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_carrier _v2_ring
    _v4_width _v20_second _v21_output _v19_first)))))))) _v5_firstCycle
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedSecondCycle
    _v1_carrier _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theActualTriplingRestrictionPermutesItsLastTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theActualTriplingRestrictionPermutesItsFirstTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) _v5_firstCycle))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_carrier
    _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (fun (_v25_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v25_entry) (fun (_v26_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v26_entry) (fun (_v27_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v27_entry) (fun (_v28_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v29_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v30_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v30_output _v28_first _v29_second)
    (fun (_v31_changed : _v1_carrier) => (@Eq _v1_carrier _v31_changed (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal
    _v1_carrier _v2_ring _v4_width _v30_output _v28_first _v29_second))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v28_first _v29_second _v30_output)
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v28_first _v29_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v28_first _v30_output)) (fun
    (_v32_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier
    _v2_ring _v4_width _v30_output _v28_first _v29_second) _v32_changed)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v30_output _v28_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v30_output _v29_second)) (fun
    (_v33_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier
    _v2_ring _v4_width _v30_output _v28_first _v29_second) _v33_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_carrier _v2_ring
    _v4_width _v30_output _v28_first _v29_second) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v28_first _v29_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v28_first _v30_output))
    (rotateReserveDeltas _v1_carrier _v2_ring _v4_width _v30_output _v28_first _v29_second))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v28_first _v29_second _v30_output)
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v28_first
    _v29_second _v30_output) (fun (_v34_changed : _v1_carrier) => (@Eq _v1_carrier _v34_changed
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v28_first _v29_second
    _v30_output))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v28_first _v29_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v28_first _v30_output))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_carrier _v2_ring
    _v4_width _v28_first _v29_second _v30_output)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedThirdCycle
    _v1_carrier _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theActualTriplingRestrictionPermutesItsFirstTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theActualTriplingRestrictionPermutesItsLastTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) _v5_firstCycle))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_carrier
    _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedFirstTwoAxes
    _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.swapTheActualPackedLastTwoAxes
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (fun (_v35_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v35_entry) (fun (_v36_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v36_entry) (fun (_v37_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => _v37_entry) (fun (_v38_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (fun (_v40_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_width)) => (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v39_second _v40_output)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v39_second _v38_first)) (fun
    (_v41_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier
    _v2_ring _v4_width _v38_first _v39_second _v40_output) _v41_changed)) (@Eq.ndrec _v1_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v38_first _v39_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v38_first _v40_output)) (fun
    (_v42_changed : _v1_carrier) => (@Eq _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier
    _v2_ring _v4_width _v38_first _v39_second _v40_output) _v42_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_carrier _v2_ring
    _v4_width _v38_first _v39_second _v40_output) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v39_second _v40_output)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v39_second _v38_first))
    (rotateReserveDeltas _v1_carrier _v2_ring _v4_width _v38_first _v39_second _v40_output))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v39_second _v40_output _v38_first)
    (@Eq.ndrec _v1_carrier (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v39_second
    _v40_output _v38_first) (fun (_v43_changed : _v1_carrier) => (@Eq _v1_carrier _v43_changed
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_carrier _v2_ring _v4_width _v39_second _v40_output
    _v38_first))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v39_second _v40_output)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_carrier _v2_ring _v4_width _v39_second _v38_first))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_carrier _v2_ring
    _v4_width _v39_second _v40_output _v38_first)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v4_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v4_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width _v4_width)
    _v4_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width
    _v4_width) _v4_width))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width _v4_width) _v4_width)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width _v4_width)
    _v4_width))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v4_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_width _v4_width) _v4_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v4_width)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v4_width))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width _v4_width)
    _v4_width)) (joinThreeReserveDigits _v1_carrier _v2_ring _v4_width) (joinThreeReserveDigits _v1_carrier _v2_ring _v4_width))
    (joinPackedDiagonalFactorsAtTheExactProductDimension _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width _v4_width) _v4_width)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_width _v4_width)
    _v4_width))))

def balancedInterpolationDiagonalAtOrder (_v1_carrier : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_carrier)) (_v3_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))))) (_v5_evaluationRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))))) (_v10_cardinal : ((∀ (_v6_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))))), ((∀ (_v7_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (fun (_v8_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_carrier _v2_ring ((fun (_v9_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))))) => (_v5_evaluationRows _v9_coefficient
    _v6_coordinate)) _v8_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_carrier _v2_ring (_v4_nodes
    _v7_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v8_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v6_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v7_coordinate)))) : Prop)) : Prop)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v3_order)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))))) (fun (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v11_changed))) (sixReserveDigits _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedBalancedFirstCycle _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.cropBalancedConvolutionCycle0
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.predecessorPreservesNaturalOrder
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (reserveWidthFitsSeedAtOrder _v3_order))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.predecessorPreservesNaturalOrder
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (reserveWidthFitsSeedAtOrder _v3_order)))
    (interpolationDiagonal _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))) _v4_nodes _v5_evaluationRows _v10_cardinal))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v12_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))))) _v12_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v13_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))))) _v13_changed)) (sixDigitCardinality (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (fun (_v14_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v14_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)) (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (aWidthWithTwoDigitsHasAnExplicitPositivePredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerPowerFlatten
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))

def joinEveryPoweredDiagonalFactorIntoTheSingleExactReserve (_v1_carrier : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_carrier)) (_v3_diagonalSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_reserveCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_diagonalSize) _v4_reserveCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize _v4_reserveCopies))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_natural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_diagonalSize) _v5_natural)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize _v5_natural)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v6_transport : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_diagonalSize) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v6_transport)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v7_transport : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v7_transport (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_diagonalSize rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_zero _v3_diagonalSize))) (fun (_v8_preceding :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_induction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_diagonalSize) _v8_preceding)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize _v8_preceding)))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize _v8_preceding) _v3_diagonalSize) (fun (_v10_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_diagonalSize) _v8_preceding)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_diagonalSize)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v10_transport)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_diagonalSize) _v8_preceding)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_diagonalSize)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize _v8_preceding))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_diagonalSize)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_diagonalSize _v8_preceding) _v3_diagonalSize))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v3_diagonalSize) _v8_preceding)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize _v8_preceding))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v3_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_carrier _v2_ring _v3_diagonalSize) _v9_induction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v3_diagonalSize))) (joinPackedDiagonalFactorsAtTheExactProductDimension _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize _v8_preceding) _v3_diagonalSize))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_preceding)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_diagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_preceding)) (fun (_v11_transport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_transport
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_diagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_preceding)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_diagonalSize _v8_preceding) _v3_diagonalSize) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v3_diagonalSize
    _v8_preceding))))) _v4_reserveCopies)

def powerReserveDiagonal (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_carrier))
    (_v3_packedTensor : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_carrier)) (_v4_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_reserveCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_reservedBlockCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_baseFace :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    _v3_packedTensor (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v4_width))) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_carrier _v2_ring _v3_packedTensor _v5_reserveCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_width _v5_reserveCopies))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier
    _v2_ring _v3_packedTensor _v5_reserveCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) _v5_reserveCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_width _v5_reserveCopies)) (DiagonalAllocation.packedCopiesRestriction
    _v1_carrier _v2_ring _v3_packedTensor
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    _v4_width) _v5_reserveCopies _v7_baseFace) (joinEveryPoweredDiagonalFactorIntoTheSingleExactReserve _v1_carrier _v2_ring
    _v4_width _v5_reserveCopies))

def splitReserveForRepeatedBlocks (_v1_carrier : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_carrier)) (_v3_tensor : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_carrier)) (_v4_blockTensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_carrier)) (_v5_blockSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_repetitions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_reserveCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_diagonalWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_diagonalFace :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    _v3_tensor (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier
    _v2_ring _v8_diagonalWidth))) (_v10_physicalBlockCoordinates :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_tensor _v5_blockSize) _v4_blockTensor)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize
    _v6_repetitions) _v7_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_diagonalWidth _v7_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v4_blockTensor _v6_repetitions))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier
    _v2_ring _v3_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_blockSize _v6_repetitions) _v7_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_tensor _v7_reserveCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v6_repetitions)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_diagonalWidth _v7_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v4_blockTensor _v6_repetitions)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_reserveCopies (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_blockSize _v6_repetitions)) (fun (_v11_transport : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_tensor _v11_transport) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_carrier _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_carrier _v2_ring _v3_tensor _v7_reserveCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v6_repetitions)))))
    (DiagonalAllocation.splitPackedCopyCount _v1_carrier _v2_ring _v3_tensor _v7_reserveCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v6_repetitions))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize
    _v6_repetitions) _v7_reserveCopies) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v7_reserveCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v6_repetitions)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier
    _v2_ring _v3_tensor _v7_reserveCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_diagonalWidth _v7_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v6_repetitions))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v4_blockTensor _v6_repetitions) (powerReserveDiagonal _v1_carrier _v2_ring _v3_tensor _v8_diagonalWidth _v7_reserveCopies
    _v6_repetitions _v9_diagonalFace)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_carrier
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier
    _v2_ring _v3_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v6_repetitions))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_tensor _v5_blockSize) _v6_repetitions)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v4_blockTensor _v6_repetitions) (DiagonalAllocation.groupPackedCopiesIntoBlocks _v1_carrier _v2_ring _v3_tensor _v5_blockSize
    _v6_repetitions) (DiagonalAllocation.packedCopiesRestriction _v1_carrier _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_carrier _v2_ring
    _v3_tensor _v5_blockSize) _v4_blockTensor _v6_repetitions _v10_physicalBlockCoordinates))))

def buildBlockReserveAtOrder (_v1_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_total :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_reserveCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_K : Type) (_v5_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v4_K)) (_v6_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v7_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    _v1_blockSize _v4_K _v5_ring _v6_order _v7_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide)) (_v12_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v4_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v6_order)))))) (_v13_evaluationRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v4_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order)))))) (_v18_cardinal : ((∀ (_v14_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order)))))), ((∀ (_v15_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order)))))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order)))) (fun (_v16_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order)))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v4_K _v5_ring ((fun (_v17_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v6_order)))))) => (_v13_evaluationRows _v17_coefficient
    _v14_coordinate)) _v16_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v4_K _v5_ring (_v12_nodes
    _v15_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v6_order)))) _v16_degree))))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v6_order)))) _v14_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v6_order)))) _v15_coordinate)))) : Prop)) : Prop)) :
    (PSigma (fun (_v19_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v4_K _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v6_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_blockSize _v2_total) _v3_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v6_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v4_K _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v6_order))) _v1_blockSize) _v2_total)))) => True)) :=
  (PSigma.mk (splitReserveForRepeatedBlocks _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v4_K _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v6_order)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v4_K _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v6_order))) _v1_blockSize) _v1_blockSize _v2_total
    _v3_reserveCopies (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v6_order)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (balancedInterpolationDiagonalAtOrder _v4_K _v5_ring _v6_order
    _v12_nodes _v13_evaluationRows _v18_cardinal)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v4_K
    _v5_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v4_K _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v6_order))) _v1_blockSize))) True.intro)

def sampledBlockInput (_v1_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_repetitionPower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_K : Type) (_v4_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v3_K)) (_v5_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v6_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_samples : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v3_K) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v3_K _v4_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v3_K _v4_ring _v7_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v3_K _v4_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v3_K _v4_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v3_K _v4_ring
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
    _v6_steps)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v3_K
    _v4_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v3_K _v4_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v5_order))) _v1_blockSize)) _v2_repetitionPower))

def alignSampledBlock (_v1_samples : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_blockSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_repetitionPower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_K : Type) (_v5_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v4_K)) (_v6_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v7_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    _v2_blockSize _v4_K _v5_ring _v6_order _v7_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide)) : (PSigma (fun
    (_v12_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v4_K
    _v5_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    (sampledBlockInput _v2_blockSize _v3_repetitionPower _v4_K _v5_ring _v6_order _v7_steps _v1_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v4_K _v5_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v4_K
    _v5_ring _v9_catalystSide)) _v3_repetitionPower))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v4_K _v5_ring _v1_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    ((PSigma.fst (PSigma.snd _v11_geometry)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v11_geometry)))
    _v3_repetitionPower)))) => True)) :=
  (PSigma.mk ((fun (_v13_reserve : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v4_K)) => (fun (_v14_seed :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v4_K)) => (fun (_v15_balance :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v4_K)) => (fun (_v16_catalyst :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v4_K)) => (fun (_v17_initial :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v4_K)) => (fun (_v18_alignment :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring _v14_seed
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring _v15_balance
    _v16_catalyst)) _v17_initial)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v4_K
    _v5_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring _v13_reserve
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring _v14_seed
    _v15_balance) _v3_repetitionPower))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    _v16_catalyst _v3_repetitionPower))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring _v13_reserve
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring _v14_seed
    _v15_balance) _v3_repetitionPower)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    _v16_catalyst _v3_repetitionPower)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring _v13_reserve
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    _v17_initial _v3_repetitionPower))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v4_K _v5_ring
    _v13_reserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K
    _v5_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    _v14_seed _v15_balance) _v3_repetitionPower)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    _v16_catalyst _v3_repetitionPower))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v4_K
    _v5_ring _v13_reserve _v13_reserve
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring _v14_seed
    _v15_balance) _v3_repetitionPower)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    _v16_catalyst _v3_repetitionPower))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    _v17_initial _v3_repetitionPower)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v4_K
    _v5_ring _v13_reserve) (PowerAlignment.packedCopiesProductRestriction _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring _v14_seed
    _v15_balance) _v16_catalyst _v17_initial _v3_repetitionPower
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v4_K
    _v5_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring _v14_seed
    _v15_balance) _v16_catalyst) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v4_K _v5_ring _v14_seed (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v4_K _v5_ring _v15_balance _v16_catalyst)) _v17_initial
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v4_K _v5_ring
    _v14_seed _v15_balance _v16_catalyst) _v18_alignment))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v4_K _v5_ring _v1_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v4_K _v5_ring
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
    _v7_steps)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K
    _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v4_K _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v6_order))) _v2_blockSize)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v4_K _v5_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v4_K
    _v5_ring _v9_catalystSide)) ((PSigma.fst (PSigma.snd _v11_geometry)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v11_geometry))) (PSigma.fst (PSigma.snd (PSigma.snd _v11_geometry)))) True.intro)

def allocateBlockDiagonalData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_tensor : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_interpolationSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_normalizationSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_catalystDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_catalystRank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_copies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_blocks
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_total : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v11_factors : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_copies _v9_blocks) = _v10_total)) (_v12_capacity :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_capacityBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies)) _v9_blocks) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize _v7_catalystRank) _v8_copies)) _v12_capacity)) :
    (PSigma (fun (_v14_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v12_capacity) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v3_tensor _v10_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_catalystDiagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_K _v2_ring _v7_catalystRank)) _v8_copies)))) => True)) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v12_capacity) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v3_tensor _v10_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_catalystDiagonalSize _v7_catalystRank) _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_catalystDiagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_K _v2_ring _v7_catalystRank)) _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v12_capacity) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v3_tensor _v10_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize
    _v7_catalystRank) _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_catalystDiagonalSize _v7_catalystRank) _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v12_capacity) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v3_tensor _v10_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies)) _v9_blocks) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize _v7_catalystRank) _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize
    _v7_catalystRank) _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v12_capacity) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies)) _v9_blocks) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize _v7_catalystRank) _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring _v3_tensor _v10_total)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.PrefixMonotonicity.packedDiagonalMonotone
    _v1_K _v2_ring _v12_capacity (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize
    _v7_catalystRank) _v8_copies)) _v13_capacityBound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies)) _v9_blocks) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize _v7_catalystRank) _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize
    _v7_catalystRank) _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring _v3_tensor _v10_total)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize
    _v7_catalystRank) _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductSwapLast _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize
    _v7_catalystRank) _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize
    _v7_catalystRank) _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_catalystDiagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_K _v2_ring _v7_catalystRank)) _v8_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies))) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies) _v9_blocks))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)) _v9_blocks))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies))) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v10_total) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v3_tensor _v8_copies) _v9_blocks) (DiagonalAllocation.splitPoweredDiagonalIntoCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies)) _v9_blocks) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_copies _v9_blocks) (fun (_v15_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v15_rewriteNatural)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies) _v9_blocks))) (DiagonalAllocation.groupPackedCopiesIntoBlocks _v1_K _v2_ring _v3_tensor _v8_copies
    _v9_blocks) _v10_total _v11_factors)) (PowerAlignment.packedCopiesProductRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)) _v9_blocks
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v4_interpolationSize)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring _v3_tensor _v8_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v4_interpolationSize)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v8_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_normalizationSize _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v8_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_tensor _v8_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring _v3_tensor _v8_copies) (DiagonalAllocation.splitPoweredDiagonalIntoCopies _v1_K _v2_ring _v5_normalizationSize
    _v8_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v3_tensor _v8_copies))) (PowerAlignment.packedCopiesProductRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize
    _v7_catalystRank) _v8_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize _v7_catalystRank)) _v8_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_catalystDiagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_K _v2_ring _v7_catalystRank)) _v8_copies) (DiagonalAllocation.splitPoweredDiagonalIntoCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize _v7_catalystRank) _v8_copies)
    (DiagonalAllocation.packedCopiesRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize _v7_catalystRank))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_catalystDiagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_K _v2_ring _v7_catalystRank)) _v8_copies
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring _v6_catalystDiagonalSize _v7_catalystRank))))) True.intro)

def allocateBlockCatalystData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_tensor : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_interpolationSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_normalizationSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_catalystDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_catalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_copies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_blocks
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_total : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v11_factors : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_copies _v9_blocks) = _v10_total)) (_v12_capacity :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_capacityBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_interpolationSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_normalizationSize _v8_copies)) _v9_blocks) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_catalystDiagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v7_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v8_copies))
    _v12_capacity)) : (PSigma (fun (_v14_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v12_capacity) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v3_tensor _v10_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_catalystDiagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v1_K _v2_ring _v7_catalystSide)) _v8_copies)))) => True)) :=
  ((fun (_v16_allocationWithEvidence : (PSigma (fun (_v15_allocation :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v12_capacity) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v3_tensor _v10_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_catalystDiagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_catalystSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v8_copies)))) => True))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v12_capacity) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v3_tensor _v10_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_catalystDiagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_catalystSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v8_copies)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)) _v9_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_catalystDiagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v1_K _v2_ring _v7_catalystSide)) _v8_copies)) (PSigma.fst _v16_allocationWithEvidence)
    (DiagonalAllocation.seedCubicCatalystCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_interpolationSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v5_normalizationSize) _v3_tensor) _v8_copies)) _v9_blocks) _v6_catalystDiagonalSize _v7_catalystSide _v8_copies))
    True.intro)) (allocateBlockDiagonalData _v1_K _v2_ring _v3_tensor _v4_interpolationSize _v5_normalizationSize
    _v6_catalystDiagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_catalystSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v8_copies
    _v9_blocks _v10_total _v11_factors _v12_capacity _v13_capacityBound))

def allocateSampledBlocks (_v1_samples : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_reserveWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_repetitionPower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_blocks :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_total : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_factors
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_repetitionPower _v5_blocks) = _v6_total)) (_v8_reserveCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_K : Type) (_v10_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v9_K)) (_v11_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v12_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v14_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v15_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v16_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    _v3_blockSize _v9_K _v10_ring _v11_order _v12_steps _v13_diagonalSize _v14_catalystSide _v15_resultSide))
    (_v17_diagonalCapacity : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_samples
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v12_steps) _v4_repetitionPower)) _v5_blocks) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_diagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v14_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v4_repetitionPower))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_reserveWidth _v8_reserveCopies))) : (PSigma (fun (_v18_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_reserveWidth _v8_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v9_K _v10_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v11_order))) _v3_blockSize) _v6_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v9_K _v10_ring
    (sampledBlockInput _v3_blockSize _v4_repetitionPower _v9_K _v10_ring _v11_order _v12_steps _v1_samples) _v5_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v9_K _v10_ring
    _v13_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v9_K
    _v10_ring _v14_catalystSide)) _v4_repetitionPower)))) => True)) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v9_K)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v9_K _v10_ring _v1_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v9_K _v10_ring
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
    _v12_steps)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v9_K
    _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v9_K _v10_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v11_order))) _v3_blockSize)) _v4_repetitionPower)) (fun
    (_v19_block : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v9_K)) => (PSigma (fun (_v20_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_reserveWidth _v8_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v9_K _v10_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v11_order))) _v3_blockSize) _v6_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v9_K _v10_ring
    _v19_block _v5_blocks) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v9_K _v10_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v9_K
    _v10_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v9_K _v10_ring
    _v13_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v9_K
    _v10_ring _v14_catalystSide)) _v4_repetitionPower)))) => True))) (allocateBlockCatalystData _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v9_K _v10_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v9_K _v10_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v11_order))) _v3_blockSize) _v1_samples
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
    _v12_steps) _v13_diagonalSize _v14_catalystSide _v4_repetitionPower _v5_blocks _v6_total _v7_factors
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_reserveWidth _v8_reserveCopies) _v17_diagonalCapacity)
    (sampledBlockInput _v3_blockSize _v4_repetitionPower _v9_K _v10_ring _v11_order _v12_steps _v1_samples) rfl)

def compactFinalSquareAlignmentAtBlockAtOrder (_v1_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_repetitionPower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_K : Type) (_v4_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v3_K)) (_v5_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v6_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    _v1_blockSize _v3_K _v4_ring _v5_order _v6_steps _v7_diagonalSize _v8_catalystSide _v9_resultSide)) : (PSigma (fun
    (_v11_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v3_K
    _v4_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v3_K _v4_ring
    ((PSigma.fst (PSigma.snd _v10_geometry))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst _v10_geometry)))
    _v2_repetitionPower) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v3_K
    _v4_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v3_K _v4_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v3_K _v4_ring _v9_resultSide)
    _v2_repetitionPower) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v3_K _v4_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v3_K _v4_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v3_K _v4_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v3_K
    _v4_ring _v8_catalystSide)) _v2_repetitionPower)))) => True)) :=
  (PSigma.mk (PowerAlignment.packedCopiesRestrictionToProduct _v3_K _v4_ring ((PSigma.fst (PSigma.snd _v10_geometry))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst _v10_geometry)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v3_K _v4_ring _v9_resultSide)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v3_K _v4_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v3_K _v4_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v3_K
    _v4_ring _v8_catalystSide)) _v2_repetitionPower (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v10_geometry))))) True.intro)

def nestedBlockCopiesReindexData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_copies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_blocks : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_total : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_factors : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_copies _v5_blocks) = _v6_total)) : (PSigma (fun
    (_v8_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side)
    _v4_copies) _v5_blocks) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v6_total)))) => True)) :=
  (PSigma.mk (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_copies _v5_blocks) (fun (_v9_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side)
    _v4_copies) _v5_blocks) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v9_endpoint)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v4_copies) _v5_blocks) (fun (_v10_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side)
    _v4_copies) _v5_blocks) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v10_endpoint)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side)
    _v4_copies) _v5_blocks) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v4_copies)) _v5_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v4_copies)
    _v5_blocks)) (PackedEndpoints.SquarePowers.copiesRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side)
    _v4_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v4_copies)) _v5_blocks
    (PackedEndpoints.SquarePowers.squareCopiesRestriction _v1_K _v2_ring _v3_side _v4_copies))
    (PackedEndpoints.SquarePowers.squareCopiesRestriction _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_side _v4_copies) _v5_blocks)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_copies _v5_blocks))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerPowerFlatten _v3_side _v4_copies _v5_blocks)) _v6_total
    _v7_factors) True.intro)

def discardCatalystAfterBlocksAtOrder (_v1_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_repetitionPower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_blocks : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_total :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_factors : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_repetitionPower _v3_blocks) = _v4_total)) (_v6_K : Type) (_v7_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v6_K)) (_v8_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v9_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v11_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    _v1_blockSize _v6_K _v7_ring _v8_order _v9_steps _v10_diagonalSize _v11_catalystSide _v12_resultSide)) : (PSigma (fun
    (_v14_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v6_K
    _v7_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K _v7_ring
    _v12_resultSide) _v2_repetitionPower) _v3_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v6_K _v7_ring
    _v10_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K
    _v7_ring _v11_catalystSide)) _v2_repetitionPower))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_resultSide _v4_total)))) => True)) :=
  ((fun (_v16_reindexingWithEvidence : (PSigma (fun (_v15_reindexing :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K _v7_ring
    _v12_resultSide) _v2_repetitionPower) _v3_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_resultSide _v4_total)))) => True))) => (PSigma.mk
    (PackedEndpoints.composePackedRestrictions _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K _v7_ring
    _v12_resultSide) _v2_repetitionPower) _v3_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v6_K _v7_ring
    _v10_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K
    _v7_ring _v11_catalystSide)) _v2_repetitionPower))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K _v7_ring
    _v12_resultSide) _v2_repetitionPower) _v3_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_resultSide _v4_total)) (PackedDiscard.discard_right_unit_factor _v6_K
    _v7_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K _v7_ring
    _v12_resultSide) _v2_repetitionPower) _v3_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v6_K _v7_ring
    _v10_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K
    _v7_ring _v11_catalystSide)) _v2_repetitionPower) (PackedUnits.packedCopies_unit_entry _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v6_K _v7_ring
    _v10_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K
    _v7_ring _v11_catalystSide)) (PackedUnits.packedProduct_unit_entry _v6_K _v7_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v6_K _v7_ring
    _v10_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v6_K
    _v7_ring _v11_catalystSide) (PackedUnits.packedDiagonal_unit_entry _v6_K _v7_ring _v10_diagonalSize (And.left (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v13_geometry))))))) (PackedUnits.packedSquare_unit_entry _v6_K _v7_ring
    _v11_catalystSide (And.left (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v13_geometry)))))))))
    _v2_repetitionPower)) (PSigma.fst _v16_reindexingWithEvidence)) True.intro)) (nestedBlockCopiesReindexData _v6_K _v7_ring
    _v12_resultSide _v2_repetitionPower _v3_blocks _v4_total _v5_factors))

def adjoinCatalyticBlockData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_input : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_output :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_catalyst :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_rounds :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_oneRound :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_input
    _v5_catalyst) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_output _v5_catalyst))) (_v8_earlierRounds :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    _v6_rounds) _v5_catalyst) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v4_output _v6_rounds) _v5_catalyst))) : (PSigma (fun (_v9_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_rounds)) _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_rounds)) _v5_catalyst))) => True)) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    _v6_rounds) _v3_input) _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    _v6_rounds) _v5_catalyst) _v3_input)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v4_output) _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductSwapLast _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    _v6_rounds) _v3_input _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    _v6_rounds) _v5_catalyst) _v3_input)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v5_catalyst) _v3_input)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v4_output) _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    _v6_rounds) _v5_catalyst) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v4_output _v6_rounds) _v5_catalyst) _v3_input _v3_input _v8_earlierRounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_input))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v5_catalyst) _v3_input)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v3_input) _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v4_output) _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductSwapLast _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v5_catalyst _v3_input)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v3_input) _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v3_input _v5_catalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v4_output) _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v3_input _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v3_input _v5_catalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_output _v5_catalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v4_output) _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring _v4_output _v6_rounds)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_input
    _v5_catalyst) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_output _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds)) _v7_oneRound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output _v6_rounds) _v4_output _v5_catalyst)))))) True.intro)

def reuseEmptyBlocksData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_input :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_output :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_catalyst :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) : (PSigma (fun (_v6_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_catalyst)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_output rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_catalyst))) => True)) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_catalyst)) True.intro)

def reuseCatalystAcrossBlocksData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_input : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_output :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_catalyst :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_rounds :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_oneRound :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_input
    _v5_catalyst) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_output _v5_catalyst))) : (PSigma (fun (_v8_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    _v6_rounds) _v5_catalyst) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v4_output _v6_rounds) _v5_catalyst))) => True)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (PSigma (fun (_v10_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    _v9_index) _v5_catalyst) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v4_output _v9_index) _v5_catalyst))) => True))) (reuseEmptyBlocksData _v1_K _v2_ring _v3_input _v4_output
    _v5_catalyst) (fun (_v11_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_induction : (PSigma (fun
    (_v12_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    _v11_previous) _v5_catalyst) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v4_output _v11_previous) _v5_catalyst))) => True))) => ((fun (_v15_witnessWithEvidence : (PSigma (fun (_v14_witness
    : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring _v3_input
    _v11_previous) _v5_catalyst) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v4_output _v11_previous) _v5_catalyst))) => True))) => (adjoinCatalyticBlockData _v1_K _v2_ring _v3_input _v4_output
    _v5_catalyst _v11_previous _v7_oneRound (PSigma.fst _v15_witnessWithEvidence))) _v13_induction))) _v6_rounds)

def selectExactSampleMaps (_v1_Y : Type) (_v2_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_property : (∀
    (_v3_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_count)) (_v4_value : _v1_Y), Prop)) (_v8_available : (∀
    (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_count)), (PSigma (fun (_v7_value : _v1_Y) => (_v5_property
    _v6_index _v7_value))))) : (PSigma (fun (_v9_points : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_Y _v2_count)) =>
    ((∀ (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_count)), (_v5_property _v10_index (_v9_points
    _v10_index))) : Prop))) :=
  (PSigma.mk (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_count)) => (PSigma.fst (_v8_available
    _v11_index))) (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_count)) => (PSigma.snd (_v8_available
    _v12_index))))

def stackWeightedSampleRestrictionsData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_source : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) (_v7_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) (_v8_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)))
    (_v12_recoversConstant : ((∀ (_v9_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v10_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights _v10_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (fun (_v11_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v9_coefficients _v11_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (_v6_nodes _v10_sample) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) _v11_coefficient)))))))) = (_v9_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_degree)))) : Prop)) (_v16_constantTensor : ((∀ (_v13_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))), ((∀
    (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_target))), ((∀ (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))), ((_v7_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_degree) _v13_first _v14_second _v15_third) =
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_target) _v13_first _v14_second _v15_third))) : Prop)) :
    Prop)) : Prop)) (_v19_nodeRestrictions : (∀ (_v17_point : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))), (PSigma (fun (_v18_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring _v3_source
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v4_target _v5_degree _v7_coefficients (_v6_nodes _v17_point)))) => True)))) : (PSigma (fun (_v20_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)) _v3_source) _v4_target)) => True)) :=
  ((fun (_v35_selectedMapsWithEvidence : (PSigma (fun (_v29_selectedMaps : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (PSigma (fun (_v23_firstMap : (∀ (_v21_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))), (∀ (_v22_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))),
    _v1_K))) => (PSigma (fun (_v26_secondMap : (∀ (_v24_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))), (∀ (_v25_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))),
    _v1_K))) => (∀ (_v27_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))), (∀ (_v28_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))),
    _v1_K)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => ((∀ (_v30_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))), ((∀
    (_v31_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_target))), ((∀ (_v32_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))), ((∀ (_v33_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (fun (_v34_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v7_coefficients _v34_coefficient _v31_first _v32_second _v33_third)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v6_nodes _v30_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v34_coefficient))))) = ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source)) (PSigma.fst (_v29_selectedMaps _v30_sample)) (PSigma.fst (PSigma.snd (_v29_selectedMaps _v30_sample)))
    (PSigma.snd (PSigma.snd (_v29_selectedMaps _v30_sample))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v3_source)) _v31_first _v32_second _v33_third))) : Prop)) : Prop)) : Prop)) : Prop)))) => ((fun (_v37_certificate : (PSigma
    (fun (_v36_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)) _v3_source) _v4_target)) => True))) => _v37_certificate)
    (PSigma.mk ((fun (_v38_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)) _v3_source) _v4_target)) => _v38_restriction) (PSigma.mk
    (fun (_v39_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_target))) => (fun (_v40_packedInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))) _v40_packedInput))) ((PSigma.fst
    ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))) _v40_packedInput)))) _v39_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source))) _v40_packedInput)))))) (PSigma.mk (fun (_v41_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))) => (fun (_v42_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source)))) => ((PSigma.fst (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))) _v42_packedInput))))) _v41_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source))) _v42_packedInput))))) (PSigma.mk (fun (_v43_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))) => (fun (_v44_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source)))) => ((PSigma.snd (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))) _v44_packedInput))))) _v43_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) _v44_packedInput))))) (fun (_v45_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))) => (fun (_v46_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))) =>
    (fun (_v47_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_target))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v48_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights _v48_sample)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))
    (PSigma.fst ((PSigma.fst _v35_selectedMapsWithEvidence) _v48_sample)) (PSigma.fst (PSigma.snd ((PSigma.fst
    _v35_selectedMapsWithEvidence) _v48_sample))) (PSigma.snd (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence)
    _v48_sample))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source)) _v45_first _v46_second
    _v47_third)))) (fun (_v49_transported : _v1_K) => (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v4_target) _v45_first _v46_second _v47_third) _v49_transported)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (fun (_v50_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v8_weights _v50_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v51_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_coefficients _v51_coefficient _v45_first _v46_second
    _v47_third) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v6_nodes _v50_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v51_coefficient)))))))) (fun (_v52_transported : _v1_K) => (@Eq _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_target) _v45_first _v46_second _v47_third)
    _v52_transported)) (@Eq.ndrec _v1_K (_v7_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_degree)
    _v45_first _v46_second _v47_third) (fun (_v53_transported : _v1_K) => (@Eq _v1_K _v53_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (fun (_v54_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v8_weights _v54_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v55_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_coefficients _v55_coefficient _v45_first _v46_second
    _v47_third) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v6_nodes _v54_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v55_coefficient)))))))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v56_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights _v56_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (fun (_v57_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v7_coefficients _v57_coefficient _v45_first _v46_second _v47_third)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v6_nodes _v56_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v57_coefficient)))))))) (fun (_v58_transported : _v1_K) => (@Eq _v1_K _v58_transported
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (fun (_v59_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v8_weights _v59_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v60_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_coefficients _v60_coefficient _v45_first _v46_second
    _v47_third) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v6_nodes _v59_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v60_coefficient)))))))))) rfl (_v7_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_degree)
    _v45_first _v46_second _v47_third) (_v12_recoversConstant (fun (_v61_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (_v7_coefficients _v61_coefficient _v45_first _v46_second _v47_third))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_target) _v45_first _v46_second _v47_third)
    (_v16_constantTensor _v45_first _v46_second _v47_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v62_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights _v62_sample)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))
    (PSigma.fst ((PSigma.fst _v35_selectedMapsWithEvidence) _v62_sample)) (PSigma.fst (PSigma.snd ((PSigma.fst
    _v35_selectedMapsWithEvidence) _v62_sample))) (PSigma.snd (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence)
    _v62_sample))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source)) _v45_first _v46_second
    _v47_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v63_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights _v63_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (fun (_v64_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v7_coefficients _v64_coefficient _v45_first _v46_second _v47_third)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v6_nodes _v63_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v64_coefficient))))))) (fun (_v65_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v8_weights _v65_sample) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source)) (PSigma.fst ((PSigma.fst _v35_selectedMapsWithEvidence) _v65_sample)) (PSigma.fst (PSigma.snd ((PSigma.fst
    _v35_selectedMapsWithEvidence) _v65_sample))) (PSigma.snd (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence)
    _v65_sample))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source)) _v45_first _v46_second _v47_third)))
    (fun (_v66_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v67_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_coefficients _v67_coefficient _v45_first _v46_second
    _v47_third) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v6_nodes _v66_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v67_coefficient))))) (fun (_v68_transported : _v1_K) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (_v8_weights _v66_sample) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v69_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_coefficients _v69_coefficient _v45_first _v46_second
    _v47_third) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v6_nodes _v66_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v69_coefficient)))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights _v66_sample)
    _v68_transported))) rfl ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source)) (PSigma.fst ((PSigma.fst _v35_selectedMapsWithEvidence) _v66_sample)) (PSigma.fst (PSigma.snd ((PSigma.fst
    _v35_selectedMapsWithEvidence) _v66_sample))) (PSigma.snd (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence)
    _v66_sample))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source)) _v45_first _v46_second _v47_third)
    ((PSigma.snd _v35_selectedMapsWithEvidence) _v66_sample _v45_first _v46_second _v47_third)))))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) (fun (_v70_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))) => (fun (_v71_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))) _v71_packedInput))) ((PSigma.fst
    ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))) _v71_packedInput)))) _v70_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source))) _v71_packedInput)))))) (fun (_v72_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))) => (fun (_v73_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source)))) => ((PSigma.fst (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))) _v73_packedInput))))) _v72_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source))) _v73_packedInput))))) (fun (_v74_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))) => (fun (_v75_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source)))) => ((PSigma.snd (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))) _v75_packedInput))))) _v74_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) _v75_packedInput))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)) _v3_source))) _v45_first _v46_second _v47_third)
    (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_target)) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) (fun (_v76_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))) => (fun (_v77_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))) _v77_packedInput))) ((PSigma.fst
    ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))) _v77_packedInput)))) _v76_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source))) _v77_packedInput)))))) (fun (_v78_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))) => (fun (_v79_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source)))) => ((PSigma.fst (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))) _v79_packedInput))))) _v78_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source))) _v79_packedInput))))) (fun (_v80_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))) => (fun (_v81_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source)))) => ((PSigma.snd (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))) _v81_packedInput))))) _v80_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) _v81_packedInput))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)) _v3_source))) _v45_first _v46_second _v47_third) (fun
    (_v82_transported : _v1_K) => (@Eq _v1_K _v82_transported ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_target)) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) (fun (_v83_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))) => (fun (_v84_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))) _v84_packedInput))) ((PSigma.fst
    ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))) _v84_packedInput)))) _v83_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source))) _v84_packedInput)))))) (fun (_v85_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))) => (fun (_v86_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source)))) => ((PSigma.fst (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))) _v86_packedInput))))) _v85_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source))) _v86_packedInput))))) (fun (_v87_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))) => (fun (_v88_packedInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source)))) => ((PSigma.snd (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))) _v88_packedInput))))) _v87_output
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) _v88_packedInput))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)) _v3_source))) _v45_first _v46_second _v47_third))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (fun (_v89_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v8_weights _v89_sample) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source)) (PSigma.fst ((PSigma.fst _v35_selectedMapsWithEvidence) _v89_sample)) (PSigma.fst (PSigma.snd ((PSigma.fst
    _v35_selectedMapsWithEvidence) _v89_sample))) (PSigma.snd (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence)
    _v89_sample))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source)) _v45_first _v46_second
    _v47_third))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.weighted_diagonal_contraction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_source) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source) _v8_weights (fun (_v90_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (fun
    (_v91_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source))) => ((PSigma.fst ((PSigma.fst _v35_selectedMapsWithEvidence) _v90_sample)) _v45_first _v91_coordinate))) (fun
    (_v92_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree))) => (fun (_v93_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))) => ((PSigma.fst (PSigma.snd ((PSigma.fst
    _v35_selectedMapsWithEvidence) _v92_sample))) _v46_second _v93_coordinate))) (fun (_v94_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => (fun
    (_v95_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) => ((PSigma.snd (PSigma.snd ((PSigma.fst _v35_selectedMapsWithEvidence) _v94_sample))) _v47_third
    _v95_coordinate))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source))))))))))) True.intro)))
    (selectExactSampleMaps (PSigma (fun (_v98_firstMap : (∀ (_v96_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))), (∀ (_v97_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))),
    _v1_K))) => (PSigma (fun (_v101_secondMap : (∀ (_v99_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))), (∀ (_v100_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))),
    _v1_K))) => (∀ (_v102_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))), (∀ (_v103_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))),
    _v1_K)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v104_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)))
    (_v113_maps : (PSigma (fun (_v107_firstMap : (∀ (_v105_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))), (∀ (_v106_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))),
    _v1_K))) => (PSigma (fun (_v110_secondMap : (∀ (_v108_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))), (∀ (_v109_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))),
    _v1_K))) => (∀ (_v111_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))), (∀ (_v112_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))),
    _v1_K))))))) => ((∀ (_v114_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))), ((∀ (_v115_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))), ((∀
    (_v116_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_target))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) (fun (_v117_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v7_coefficients _v117_coefficient _v114_first
    _v115_second _v116_third) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v6_nodes _v104_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v117_coefficient))))) = ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source)) (PSigma.fst _v113_maps) (PSigma.fst (PSigma.snd _v113_maps)) (PSigma.snd (PSigma.snd _v113_maps))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source)) _v114_first _v115_second _v116_third))) : Prop)) :
    Prop)) : Prop)) (fun (_v118_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree))) => ((fun (_v120_sampleRestrictionWithEvidence : (PSigma
    (fun (_v119_sampleRestriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring _v3_source
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v4_target _v5_degree _v7_coefficients (_v6_nodes _v118_sample)))) => True))) => (PSigma.mk (PSigma.mk (PSigma.fst (PSigma.fst
    _v120_sampleRestrictionWithEvidence)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.fst _v120_sampleRestrictionWithEvidence)))
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst _v120_sampleRestrictionWithEvidence)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.fst _v120_sampleRestrictionWithEvidence)))))) (_v19_nodeRestrictions _v118_sample)))))

def tensorPowerStageCoefficientsData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_source : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_copies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_polynomialStage :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    _v3_source _v4_target _v6_degree)) (_v8_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies
    _v6_degree)))) (_v10_units : (∀ (_v9_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies
    _v6_degree)))), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring (_v8_nodes _v9_position)))) :
    (PSigma (fun (_v11_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)))) => (PProd ((∀ (_v12_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies)))), ((∀ (_v13_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies)))), ((∀ (_v14_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies)))), ((_v11_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)) _v12_first _v13_second _v14_third) =
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies)) _v12_first _v13_second _v14_third))) : Prop)) : Prop)) : Prop) (∀ (_v15_point :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)))), (PSigma (fun (_v16_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_source _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree) _v11_coefficients (_v8_nodes
    _v15_point)))) => True)))))) :=
  (PSigma.mk (PowerCoefficients.tensorPowerCoefficients _v1_K _v2_ring _v4_target _v5_copies _v6_degree (PSigma.fst
    _v7_polynomialStage)) (PProd.mk (PowerCoefficientLaws.tensorPowerCoefficients_constant _v1_K _v2_ring _v4_target _v5_copies
    _v6_degree (PSigma.fst _v7_polynomialStage) (PSigma.fst (PSigma.snd _v7_polynomialStage))) (fun (_v17_point :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_source _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K
    _v2_ring _v4_target _v6_degree (PSigma.fst _v7_polynomialStage) (_v8_nodes _v17_point)) _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)
    (PowerCoefficients.tensorPowerCoefficients _v1_K _v2_ring _v4_target _v5_copies _v6_degree (PSigma.fst _v7_polynomialStage))
    (_v8_nodes _v17_point)) (PowerRestriction.packedCopiesRestriction _v1_K _v2_ring _v3_source
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v4_target _v6_degree (PSigma.fst _v7_polynomialStage) (_v8_nodes _v17_point)) _v5_copies ((PSigma.snd (PSigma.snd
    _v7_polynomialStage)) (_v8_nodes _v17_point) (_v10_units _v17_point))) (PowerCoefficientLaws.tensorPowerEvaluationRestriction
    _v1_K _v2_ring _v4_target _v5_copies _v6_degree (PSigma.fst _v7_polynomialStage) (_v8_nodes _v17_point))) True.intro))))

def exactifyPolynomialStageData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_source : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_copies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_polynomialStage :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    _v3_source _v4_target _v6_degree)) (_v8_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies
    _v6_degree)))) (_v10_units : (∀ (_v9_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies
    _v6_degree)))), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring (_v8_nodes _v9_position))))
    (_v11_weights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies
    _v6_degree)))) (_v15_recoversConstant : ((∀ (_v12_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies
    _v6_degree)))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies
    _v6_degree)) (fun (_v13_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies
    _v6_degree)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v11_weights _v13_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)) (fun (_v14_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v12_coefficients _v14_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v8_nodes _v13_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)) _v14_coefficient)))))))) = (_v12_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies
    _v6_degree))))) : Prop)) : (PSigma (fun (_v16_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies
    _v6_degree))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring _v3_source _v5_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies))) => True)) :=
  ((fun (_v23_coefficientsWithEvidence : (PSigma (fun (_v17_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)))) => (PProd ((∀ (_v18_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies)))), ((∀ (_v19_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies)))), ((∀ (_v20_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies)))), ((_v17_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)) _v18_first _v19_second _v20_third) =
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies)) _v18_first _v19_second _v20_third))) : Prop)) : Prop)) : Prop) (∀ (_v21_point :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree)))), (PSigma (fun (_v22_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_source _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v4_target _v5_copies) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree) _v17_coefficients (_v8_nodes
    _v21_point)))) => True))))))) => (stackWeightedSampleRestrictionsData _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_source _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring _v4_target _v5_copies) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_copies _v6_degree) _v8_nodes
    (PSigma.fst _v23_coefficientsWithEvidence) _v11_weights _v15_recoversConstant (PProd.fst (PSigma.snd
    _v23_coefficientsWithEvidence)) (PProd.snd (PSigma.snd _v23_coefficientsWithEvidence)))) (tensorPowerStageCoefficientsData
    _v1_K _v2_ring _v3_source _v4_target _v5_copies _v6_degree _v7_polynomialStage _v8_nodes _v10_units))

def diagonalStageSuccessorData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_source : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_middle :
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength)) _v4_middle) _v5_target)) : (PSigma (fun
    (_v10_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_tailLength))) _v3_source) _v5_target)) => True)) :=
  (PSigma.mk (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength) _v6_nodeCount) (fun (_v11_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v11_rewriteNatural) _v3_source) _v5_target))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount
    _v7_tailLength) _v6_nodeCount)) _v3_source)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_nodeCount)) _v3_source) _v5_target
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount
    _v7_tailLength) _v6_nodeCount))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_nodeCount)) _v3_source _v3_source
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength) _v6_nodeCount)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_source))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_nodeCount)) _v3_source) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_nodeCount) _v3_source)) _v5_target
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_nodeCount) _v3_source)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_nodeCount) _v3_source)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength)) _v4_middle) _v5_target
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v6_nodeCount) _v3_source) _v4_middle
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount _v7_tailLength))) _v8_firstStep) _v9_tail)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_tailLength)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v6_nodeCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_tailLength)) (fun (_v12_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v12_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_nodeCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_tailLength)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v6_nodeCount _v7_tailLength) _v6_nodeCount) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v6_nodeCount
    _v7_tailLength))) True.intro)

def diagonalStageZeroData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_tensor
    : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_nodeCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PSigma (fun (_v5_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor) _v3_tensor)) => True)) :=
  (PSigma.mk (((fun (_v7_restrictionBuilder : (∀ (_v6_identityInput :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))), (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor) _v3_tensor))) => _v7_restrictionBuilder) (fun (_v8_identityRestriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) => (PSigma.mk (fun (_v9_output0 : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) => ((PSigma.fst _v8_identityRestriction)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_output0))))
    (PSigma.mk (fun (_v10_output1 : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) => ((PSigma.fst (PSigma.snd _v8_identityRestriction))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v10_output1)))) (PSigma.mk (fun (_v11_output2 : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_identityRestriction))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v11_output2)))) (fun (_v12_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) => (fun (_v13_y :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) =>
    (fun (_v14_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_tensor))) => (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z))) (fun
    (_v15_endpoint : _v1_K) => (@Eq _v1_K _v15_endpoint ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (PSigma.fst _v8_identityRestriction) (PSigma.fst (PSigma.snd _v8_identityRestriction)) (PSigma.fst (PSigma.snd
    (PSigma.snd _v8_identityRestriction))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z)))))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v8_identityRestriction))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z)))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor) _v12_x _v13_y _v14_z) (@Eq.ndrec _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v13_y) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z)) (fun (_v16_endpoint : _v1_K) => (@Eq _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z)))
    _v16_endpoint)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z))) (fun
    (_v17_endpoint : (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))) =>
    (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v13_y) _v17_endpoint))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_y))) (fun
    (_v18_endpoint : (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))) =>
    (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x)
    _v18_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z))))))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x))) (fun
    (_v19_endpoint : (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))) =>
    (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor)) _v19_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z))))))
    rfl (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_x)))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v13_y)))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_z)))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor) _v12_x _v13_y _v14_z)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor) _v12_x _v13_y _v14_z))))))))))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionIdentity _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_nodeCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_tensor)))) True.intro)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification

end
