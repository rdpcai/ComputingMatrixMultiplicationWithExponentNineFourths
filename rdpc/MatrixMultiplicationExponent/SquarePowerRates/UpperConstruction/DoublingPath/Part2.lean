import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath.Part1

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath

theorem squareRateBound (_v1_leftNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_leftDenominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_middleNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_middleDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftNumerator
    _v4_middleDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_middleNumerator _v2_leftDenominator))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftNumerator _v1_leftNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_middleDenominator _v4_middleDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_middleNumerator
    _v3_middleNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_leftDenominator _v2_leftDenominator))) :=
  (multiplyRateBounds _v1_leftNumerator _v2_leftDenominator _v3_middleNumerator _v4_middleDenominator _v1_leftNumerator
    _v2_leftDenominator _v3_middleNumerator _v4_middleDenominator _v5_first _v5_first)

theorem squaringAProductSquaresItsTwoFactors (_v1_leftFactor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rightFactor
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))) :=
  ((fun (_v6_symmetryOfNat : (∀ (_v3_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v4_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v5_equality : (_v3_naturalA = _v4_naturalB)), (_v4_naturalB =
    _v3_naturalA))))) => ((fun (_v12_transitivityOfNat : (∀ (_v7_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v8_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v9_naturalC :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v10_leftEquality : (_v7_naturalA = _v8_naturalB)), (∀
    (_v11_rightEquality : (_v8_naturalB = _v9_naturalC)), (_v7_naturalA = _v9_naturalC))))))) => ((fun (_v18_congruenceOnNat : (∀
    (_v13_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v14_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v16_operation : (∀ (_v15_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v17_equality :
    (_v13_naturalA = _v14_naturalB)), ((_v16_operation _v13_naturalA) = (_v16_operation _v14_naturalB))))))) => ((fun
    (_v19_checkedAtDeclarationType : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))) =>
    _v19_checkedAtDeclarationType) (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)) (fun (_v20_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v20_arithmeticArgument)) (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)) (_v6_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_rightFactor _v1_leftFactor _v2_rightFactor))
    (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v1_leftFactor) _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor) _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor)) (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor) (fun
    (_v21_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v21_arithmeticArgument _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_rightFactor _v1_leftFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor _v2_rightFactor _v2_rightFactor))))) (_v6_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))))) (fun (_v22_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v23_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v25_operation : (∀ (_v24_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v26_equality : (_v22_naturalA = _v23_naturalB)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_naturalA (fun (_v27_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v25_operation _v22_naturalA) = (_v25_operation _v27_rewriteNatural)))
    rfl _v23_naturalB _v26_equality))))))) (fun (_v28_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v29_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v30_naturalC :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v31_leftEquality : (_v28_naturalA = _v29_naturalB)) => (fun
    (_v32_rightEquality : (_v29_naturalB = _v30_naturalC)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v29_naturalB (fun (_v33_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v28_naturalA _v33_rewriteNatural)) _v31_leftEquality _v30_naturalC
    _v32_rightEquality)))))))) (fun (_v34_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v35_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v36_equality : (_v34_naturalA = _v35_naturalB)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v34_naturalA (fun (_v37_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v37_rewriteNatural
    _v34_naturalA)) rfl _v35_naturalB _v36_equality)))))

theorem shiftedEndpointFourthPower (_v1_doubleSeed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_predecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_exact : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_predecessor) = _v1_doubleSeed)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_predecessor _v2_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_doubleSeed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_doubleSeed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_doubleSeed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_doubleSeed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_doubleSeed _v1_doubleSeed))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed)))) (fun (_v4_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_doubleSeed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_doubleSeed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_doubleSeed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_doubleSeed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_doubleSeed _v1_doubleSeed)))) (squareRateBound (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_predecessor) _v1_doubleSeed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_doubleSeed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_doubleSeed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed))) _v2_predecessor) (fun (_v5_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_doubleSeed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_doubleSeed))) _v1_doubleSeed))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_predecessor) (fun
    (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_changed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_changed))) _v2_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_changed))) _v6_changed))) (shiftedEndpointSquare _v2_predecessor)
    _v1_doubleSeed _v3_exact) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed))) (fun (_v7_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v7_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v2_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed))) _v2_predecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed)) _v2_predecessor)) (fun (_v8_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v2_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed))) _v8_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)))) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed))) _v9_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed)) _v2_predecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_predecessor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed))) (fun (_v10_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v10_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed)) _v2_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_predecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed))) _v2_predecessor) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed))) _v2_predecessor) (fun (_v11_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed))) _v2_predecessor))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)) _v2_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)) _v2_predecessor))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_predecessor _v2_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v2_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v2_predecessor)) (fun (_v12_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_doubleSeed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_doubleSeed)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_predecessor
    _v2_predecessor)) (squaringAProductSquaresItsTwoFactors (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v2_predecessor)))

theorem thePredecessorDoesNotExceedItsNaturalArgument (_v1_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v1_value) _v1_value)
    :=
  ((fun (_v7_transitivityOfNat : (∀ (_v2_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v3_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v4_naturalC : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v5_leftEquality : (_v2_naturalA = _v3_naturalB)), (∀ (_v6_rightEquality : (_v3_naturalB = _v4_naturalC)), (_v2_naturalA =
    _v4_naturalC))))))) => ((fun (_v13_congruenceOnNat : (∀ (_v8_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v9_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v11_operation : (∀ (_v10_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v12_equality :
    (_v8_naturalA = _v9_naturalB)), ((_v11_operation _v8_naturalA) = (_v11_operation _v9_naturalB))))))) => ((fun
    (_v14_checkedAtDeclarationType : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v1_value) _v1_value)) => _v14_checkedAtDeclarationType)
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v15_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_trialBound) _v15_trialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v16_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v17_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v16_previousTrialBound) _v16_previousTrialBound)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v16_previousTrialBound _v18_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v19_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v16_previousTrialBound _v16_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v16_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v16_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v16_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound) (_v7_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v16_previousTrialBound rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v16_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v13_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v16_previousTrialBound rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_previousTrialBound (fun
    (_v20_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v16_previousTrialBound)))))) _v1_value))) (fun (_v21_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v22_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v24_operation : (∀ (_v23_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v25_equality : (_v21_naturalA = _v22_naturalB)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v21_naturalA (fun (_v26_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v24_operation _v21_naturalA) = (_v24_operation _v26_rewriteNatural)))
    rfl _v22_naturalB _v25_equality))))))) (fun (_v27_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v28_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v29_naturalC :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v30_leftEquality : (_v27_naturalA = _v28_naturalB)) => (fun
    (_v31_rightEquality : (_v28_naturalB = _v29_naturalC)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v28_naturalB (fun (_v32_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v27_naturalA _v32_rewriteNatural)) _v30_leftEquality _v29_naturalC
    _v31_rightEquality)))))))

theorem strideDoublingAllowance (_v1_seed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_positive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_seed)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed
    _v1_seed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (fun (_v3_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_changed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_changed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (fun (_v4_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    _v4_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (fun (_v5_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (shiftedEndpointFourthPower
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (positiveWidthsAreTheirSuccessorOfPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_positive))) (thePredecessorDoesNotExceedItsNaturalArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))) (fun (_v6_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    _v6_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (fun (_v7_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    _v7_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (fun (_v8_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) _v8_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed
    _v1_seed) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_two _v1_seed)))

theorem advancePublishedRateByStrides (_v1_seed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rounds :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_oldTop : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_oldBottom : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_newTop :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_newBottom : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_seed)) (_v8_oldPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_oldBottom)) (_v9_oldBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_oldBottom (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_oldTop (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds))))) (_v10_stepBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed
    _v1_seed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldTop
    _v3_oldTop) _v3_oldTop)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_newBottom _v6_newBottom) _v6_newBottom)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newTop _v5_newTop)
    _v5_newTop)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldBottom
    _v4_oldBottom) _v4_oldBottom)))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v6_newBottom (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_newTop
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))))) :=
  (boundRewritten (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v6_newBottom (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_newTop
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_newBottom _v6_newBottom) _v6_newBottom))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newTop _v5_newTop) _v5_newTop)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds)))) (multiplyAligned
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_newBottom (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_newBottom
    _v6_newBottom) _v6_newBottom) (advanceSeedNumerator _v1_seed _v2_rounds) (thirdNaturalPowerIsTheRecordedCube _v6_newBottom))
    (multiplyAligned (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_newTop
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newTop _v5_newTop) _v5_newTop)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds))) (thirdNaturalPowerIsTheRecordedCube _v5_newTop)
    (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds)))
    (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finite_orbit_power_addition (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_changed (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v2_rounds))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (thirdNaturalPowerIsTheRecordedCube (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))) (carryStrideRate
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed
    _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldTop _v3_oldTop)
    _v3_oldTop) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldBottom
    _v4_oldBottom) _v4_oldBottom) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newTop _v5_newTop) _v5_newTop)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_newBottom
    _v6_newBottom) _v6_newBottom) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldBottom
    _v4_oldBottom) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v4_oldBottom (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_oldBottom (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_oldBottom _v8_oldPositive _v8_oldPositive) _v8_oldPositive)
    (strideDoublingAllowance _v1_seed _v7_positive) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_oldTop (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v12_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldBottom _v4_oldBottom) _v4_oldBottom))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_changed (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_oldBottom
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_rounds))) _v13_changed)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_oldTop
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v2_rounds))))) _v9_oldBound (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldBottom _v4_oldBottom) _v4_oldBottom)
    (thirdNaturalPowerIsTheRecordedCube _v4_oldBottom)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldTop _v3_oldTop) _v3_oldTop) (thirdNaturalPowerIsTheRecordedCube
    _v3_oldTop)) _v10_stepBound))

theorem readPreservedOrdinal (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_newSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_newRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps))) (_v8_extension : (PSigma (fun (_v5_embedding :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v6_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps) (_v5_embedding _v6_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v6_ordinal))) : Prop) ((∀ (_v7_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v4_newRows (_v5_embedding _v7_old)) = (_v2_rows
    _v7_old))) : Prop))))) : ((∀ (_v9_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((∀ (_v10_new :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps))),
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v9_old) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_newSteps) _v10_new)) → ((_v2_rows _v9_old) = (_v4_newRows _v10_new))) : Prop)) : Prop)) : Prop) :=
  (fun (_v11_before : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (fun (_v12_after : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps))) => (fun (_v13_sameIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v11_before) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_newSteps) _v12_after))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)) ((PSigma.fst _v8_extension) _v11_before) (fun
    (_v14_changed : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_newSteps))) => ((_v2_rows _v11_before) = (_v4_newRows _v14_changed))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v4_newRows ((PSigma.fst
    _v8_extension) _v11_before)) (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v15_changed (_v4_newRows
    ((PSigma.fst _v8_extension) _v11_before)))) rfl (_v2_rows _v11_before) ((And.right (PSigma.snd _v8_extension)) _v11_before))
    _v12_after (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps) ((PSigma.fst _v8_extension) _v11_before) _v12_after
    (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_newSteps) ((PSigma.fst _v8_extension) _v11_before)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v11_before)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)
    _v12_after) ((And.left (PSigma.snd _v8_extension)) _v11_before) _v13_sameIndex))))))

theorem twoCopiesOfTheCurrentSideEqualThePublishedNextSide (_v1_seedSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_rounds : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))))
    :=
  ((fun (_v6_symmetryOfNat : (∀ (_v3_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v4_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v5_equality : (_v3_naturalA = _v4_naturalB)), (_v4_naturalB =
    _v3_naturalA))))) => ((fun (_v12_transitivityOfNat : (∀ (_v7_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v8_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v9_naturalC :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v10_leftEquality : (_v7_naturalA = _v8_naturalB)), (∀
    (_v11_rightEquality : (_v8_naturalB = _v9_naturalC)), (_v7_naturalA = _v9_naturalC))))))) => ((fun (_v18_congruenceOnNat : (∀
    (_v13_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v14_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v16_operation : (∀ (_v15_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v17_equality :
    (_v13_naturalA = _v14_naturalB)), ((_v16_operation _v13_naturalA) = (_v16_operation _v14_naturalB))))))) => ((fun
    (_v19_checkedAtDeclarationType : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))))
    => _v19_checkedAtDeclarationType) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v20_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) _v20_pointTransport)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v21_pointTransport : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    _v21_pointTransport)) (_v6_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_two
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)
    _v1_seedSide)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) _v1_seedSide))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)
    _v1_seedSide)) (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))
    (fun (_v22_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide _v22_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (_v6_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seedSide)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seedSide)
    (fun (_v23_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v23_arithmeticArgument (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)
    _v1_seedSide) (fun (_v24_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v24_arithmeticArgument)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))))
    (_v6_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) _v1_seedSide)) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) _v1_seedSide)) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))
    (fun (_v25_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide _v25_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (_v6_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seedSide)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seedSide)
    (fun (_v26_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v26_arithmeticArgument (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)
    _v1_seedSide) (fun (_v27_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v27_arithmeticArgument)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_rounds))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)) (fun (_v28_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seedSide
    _v28_arithmeticArgument)) (_v6_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_rounds)))))) (fun (_v29_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v30_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v32_operation : (∀ (_v31_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v33_equality :
    (_v29_naturalA = _v30_naturalB)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v29_naturalA (fun
    (_v34_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v32_operation _v29_naturalA) = (_v32_operation
    _v34_rewriteNatural))) rfl _v30_naturalB _v33_equality))))))) (fun (_v35_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v36_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v37_naturalC : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v38_leftEquality : (_v35_naturalA =
    _v36_naturalB)) => (fun (_v39_rightEquality : (_v36_naturalB = _v37_naturalC)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v36_naturalB (fun (_v40_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v35_naturalA
    _v40_rewriteNatural)) _v38_leftEquality _v37_naturalC _v39_rightEquality)))))))) (fun (_v41_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v42_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v43_equality : (_v41_naturalA = _v42_naturalB)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v41_naturalA (fun (_v44_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v44_rewriteNatural _v41_naturalA)) rfl _v42_naturalB _v43_equality)))))

def publishStrideRound (_v1_seed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rounds :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) (_v5_positiveSeed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_seed)) (_v6_prefix : (DoublingPathPrefix _v1_seed _v2_rounds
    _v3_steps _v4_rows)) (_v7_increased : (DiagonalIncrease _v3_steps _v4_rows
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v3_steps) _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) (_v8_sealed : (EndedRound _v3_steps _v4_rows (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd _v7_increased)))))) : (PSigma (fun (_v9_extendedSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v10_extendedRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_extendedSteps))) => (And (DoublingPathPrefix _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds) _v9_extendedSteps _v10_extendedRows) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v3_steps _v9_extendedSteps) ((∀ (_v11_old :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))), ((∀
    (_v12_new : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_extendedSteps))), ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v11_old) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_extendedSteps) _v12_new)) → ((_v4_rows _v11_old) = (_v10_extendedRows _v12_new))) : Prop)) : Prop)) : Prop))))))) :=
  ((fun (_v17_record : (PSigma (fun (_v13_extendedSteps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v14_extendedRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_extendedSteps))) => (And (DoublingPathPrefix _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds) _v13_extendedSteps _v14_extendedRows) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v3_steps _v13_extendedSteps) ((∀ (_v15_old :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))), ((∀
    (_v16_new : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_extendedSteps))), ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v15_old) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_extendedSteps) _v16_new)) → ((_v4_rows _v15_old) = (_v14_extendedRows _v16_new))) : Prop)) : Prop)) : Prop)))))))) =>
    _v17_record) (PSigma.mk (PSigma.fst _v8_sealed) (PSigma.mk (PSigma.fst (PSigma.snd _v8_sealed)) (And.intro (And.intro
    (And.left (PSigma.snd (PSigma.snd (PSigma.snd _v8_sealed)))) (And.intro (And.left (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v4_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_steps)) (fun (_v18_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((PSigma.fst
    _v18_changed) = _v1_seed) (And ((PSigma.fst (PSigma.snd _v18_changed)) = _v1_seed) (And ((PSigma.fst (PSigma.snd (PSigma.snd
    _v18_changed))) = _v1_seed) ((PSigma.snd (PSigma.snd (PSigma.snd _v18_changed))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And.intro
    (And.left (And.right _v6_prefix)) (And.intro (And.left (And.right (And.right _v6_prefix))) (And.intro (And.left (And.right
    (And.right (And.right _v6_prefix)))) (And.left (And.right (And.right (And.right (And.right _v6_prefix)))))))) ((PSigma.fst
    (PSigma.snd _v8_sealed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v8_sealed)))
    ((readPreservedOrdinal _v3_steps _v4_rows (PSigma.fst _v8_sealed) (PSigma.fst (PSigma.snd _v8_sealed)) (PSigma.fst (PSigma.snd
    (PSigma.snd _v8_sealed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v8_sealed)) rfl))) (And.intro (And.left (And.right
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v4_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_steps)) (fun (_v19_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((PSigma.fst
    _v19_changed) = _v1_seed) (And ((PSigma.fst (PSigma.snd _v19_changed)) = _v1_seed) (And ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_changed))) = _v1_seed) ((PSigma.snd (PSigma.snd (PSigma.snd _v19_changed))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And.intro
    (And.left (And.right _v6_prefix)) (And.intro (And.left (And.right (And.right _v6_prefix))) (And.intro (And.left (And.right
    (And.right (And.right _v6_prefix)))) (And.left (And.right (And.right (And.right (And.right _v6_prefix)))))))) ((PSigma.fst
    (PSigma.snd _v8_sealed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v8_sealed)))
    ((readPreservedOrdinal _v3_steps _v4_rows (PSigma.fst _v8_sealed) (PSigma.fst (PSigma.snd _v8_sealed)) (PSigma.fst (PSigma.snd
    (PSigma.snd _v8_sealed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v8_sealed)) rfl)))) (And.intro (And.left (And.right
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v4_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_steps)) (fun (_v20_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((PSigma.fst
    _v20_changed) = _v1_seed) (And ((PSigma.fst (PSigma.snd _v20_changed)) = _v1_seed) (And ((PSigma.fst (PSigma.snd (PSigma.snd
    _v20_changed))) = _v1_seed) ((PSigma.snd (PSigma.snd (PSigma.snd _v20_changed))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And.intro
    (And.left (And.right _v6_prefix)) (And.intro (And.left (And.right (And.right _v6_prefix))) (And.intro (And.left (And.right
    (And.right (And.right _v6_prefix)))) (And.left (And.right (And.right (And.right (And.right _v6_prefix)))))))) ((PSigma.fst
    (PSigma.snd _v8_sealed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v8_sealed)))
    ((readPreservedOrdinal _v3_steps _v4_rows (PSigma.fst _v8_sealed) (PSigma.fst (PSigma.snd _v8_sealed)) (PSigma.fst (PSigma.snd
    (PSigma.snd _v8_sealed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v8_sealed)) rfl))))) (And.intro (And.right (And.right
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v4_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_steps)) (fun (_v21_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((PSigma.fst
    _v21_changed) = _v1_seed) (And ((PSigma.fst (PSigma.snd _v21_changed)) = _v1_seed) (And ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_changed))) = _v1_seed) ((PSigma.snd (PSigma.snd (PSigma.snd _v21_changed))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And.intro
    (And.left (And.right _v6_prefix)) (And.intro (And.left (And.right (And.right _v6_prefix))) (And.intro (And.left (And.right
    (And.right (And.right _v6_prefix)))) (And.left (And.right (And.right (And.right (And.right _v6_prefix)))))))) ((PSigma.fst
    (PSigma.snd _v8_sealed)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v8_sealed)))
    ((readPreservedOrdinal _v3_steps _v4_rows (PSigma.fst _v8_sealed) (PSigma.fst (PSigma.snd _v8_sealed)) (PSigma.fst (PSigma.snd
    (PSigma.snd _v8_sealed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v8_sealed)) rfl))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd _v7_increased)))) (fun (_v22_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((PSigma.fst
    _v22_changed) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))))
    (And ((PSigma.fst (PSigma.snd _v22_changed)) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd _v22_changed))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd _v22_changed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))))))) (And.intro (chainEqualities (PSigma.fst (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd _v7_increased))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))) (And.left (And.right (And.right (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v7_increased))))))) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight _v1_seed _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))
    (twoCopiesOfTheCurrentSideEqualThePublishedNextSide _v1_seed _v2_rounds))) (And.intro (chainEqualities (PSigma.fst (PSigma.snd
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v7_increased)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds))) (And.left (And.right (And.right (And.right (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v7_increased)))))))) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_seed (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight _v1_seed _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))
    (twoCopiesOfTheCurrentSideEqualThePublishedNextSide _v1_seed _v2_rounds))) (advancePublishedRateByStrides _v1_seed _v2_rounds
    (PSigma.fst (PSigma.snd (PSigma.snd (_v4_rows
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v3_steps))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v4_rows
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v3_steps))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v7_increased))))))) (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v7_increased))))))) _v5_positiveSeed (And.left (And.right
    (And.right (And.right ((And.left _v6_prefix)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v3_steps)))))) (And.right
    (And.right (And.right (And.right (And.right (And.right (And.right _v6_prefix))))))) (And.right (And.right (And.right
    (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v7_increased))))))))))) ((PSigma.fst (PSigma.snd _v8_sealed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst _v8_sealed)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((PSigma.fst
    (PSigma.snd _v8_sealed)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition
    (PSigma.fst _v8_sealed))) (fun (_v23_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v23_changed ((PSigma.fst
    (PSigma.snd _v8_sealed)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition
    (PSigma.fst _v8_sealed))))) rfl (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v7_increased)))) (And.right (And.right
    (PSigma.snd (PSigma.snd (PSigma.snd _v8_sealed)))))))))))) (And.intro (And.left (And.right (PSigma.snd (PSigma.snd (PSigma.snd
    _v8_sealed))))) (readPreservedOrdinal _v3_steps _v4_rows (PSigma.fst _v8_sealed) (PSigma.fst (PSigma.snd _v8_sealed))
    (PSigma.fst (PSigma.snd (PSigma.snd _v8_sealed)))))))))

abbrev WrittenRow (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_appended :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) : Type _ :=
  (PSigma (fun (_v4_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v5_table :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_size))) => (PSigma (fun (_v9_preservation : (PSigma (fun
    (_v6_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_size)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v7_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_size) (_v6_embedding _v7_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v7_ordinal))) : Prop) ((∀ (_v8_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v5_table (_v6_embedding _v8_old)) = (_v2_rows
    _v8_old))) : Prop))))) => (And ((∀ (_v10_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_size))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v4_size _v5_table
    _v10_position)) : Prop) ((_v5_table
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_size)) = _v3_appended))))))))

theorem appendingARecipeRowPreservesEveryOldValidityWitness (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_oldRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_newRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) (_v4_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v5_oldEvidence : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps
    _v2_oldRows _v4_oldPosition)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) :=
  ((fun (_v9_symmetryOfNat : (∀ (_v6_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v7_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v8_equality : (_v6_naturalA = _v7_naturalB)), (_v7_naturalB =
    _v6_naturalA))))) => ((fun (_v10_checkedAtDeclarationType :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) => _v10_checkedAtDeclarationType) ((fun
    (_v11_expectedProof : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) => _v11_expectedProof) (And.intro
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v4_oldPosition) (fun (_v12_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v12_pointTransport))) (And.left _v5_oldEvidence)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v13_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v13_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition))) (And.intro
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v4_oldPosition) (fun (_v14_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v14_pointTransport)))) (And.left (And.right
    _v5_oldEvidence)) (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v15_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v15_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition))) (And.intro
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v4_oldPosition) (fun (_v16_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v16_pointTransport))))) (And.left
    (And.right (And.right _v5_oldEvidence)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v17_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v17_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition))) (And.intro
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v4_oldPosition) (fun (_v18_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v18_pointTransport))))) (And.left
    (And.right (And.right (And.right _v5_oldEvidence))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v19_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v19_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition))) (Or.elim
    (And.right (And.right (And.right (And.right _v5_oldEvidence)))) (fun (_v20_oldLeft : (Or
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (_v2_oldRows _v4_oldPosition)) (PSigma.snd (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (_v2_oldRows _v4_oldPosition))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))))) => (@Or.inl (Or
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))) (Or (Exists (fun (_v21_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v21_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v21_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v21_earlier))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v21_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v21_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Or (Exists (fun (_v22_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v22_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v22_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v22_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v22_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v22_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Or (Exists (fun (_v23_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v23_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (Exists (fun (_v24_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v24_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v23_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v24_rightEarlier))) (And (Exists
    (fun (_v25_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v25_radius) (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v23_earlier))) _v25_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v24_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) _v25_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v23_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v24_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v23_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v24_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v24_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v23_earlier))))))))))))))))) (Exists
    (fun (_v26_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v26_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v26_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v26_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v26_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v26_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))))))))))))) (Or.elim _v20_oldLeft (fun
    (_v27_oldLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (_v2_oldRows _v4_oldPosition)) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) => (@Or.inl (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v28_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v28_pointTransport)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v29_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v29_pointTransport) (PSigma.snd (PSigma.snd (PSigma.snd
    (_v2_oldRows _v4_oldPosition))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v30_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd _v30_pointTransport)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (_v2_oldRows _v4_oldPosition)) (PSigma.snd (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) _v27_oldLeft
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v31_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v31_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v32_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v32_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v33_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v33_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition))))) (fun
    (_v34_oldRight : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition)))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) => (@Or.inr
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v35_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v35_pointTransport)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v36_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v36_pointTransport)) (PSigma.snd (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v37_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd _v37_pointTransport)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) _v34_oldRight
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v38_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v38_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v39_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v39_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v40_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v40_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))))))) (fun
    (_v47_oldRight : (Or (Exists (fun (_v41_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v41_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (_v2_oldRows _v41_earlier)) (PSigma.fst
    (_v2_oldRows _v4_oldPosition))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (_v2_oldRows
    _v41_earlier))) (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v41_earlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v41_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition))))))))))) (Or (Exists (fun (_v42_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v42_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (PSigma.snd (_v2_oldRows _v42_earlier))))
    (And ((PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) = (PSigma.fst (_v2_oldRows _v42_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v42_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v42_earlier))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))))))) (Or (Exists (fun (_v43_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v43_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (Exists (fun (_v44_rightEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v44_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v43_earlier))) (And
    ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v44_rightEarlier))) (And (Exists (fun (_v45_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v45_radius)
    (And ((PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (_v2_oldRows _v43_earlier))) _v45_radius)) ((PSigma.fst (PSigma.snd (_v2_oldRows _v44_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) _v45_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v43_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v44_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v43_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v44_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v44_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v43_earlier))))))))))))))))) (Exists (fun
    (_v46_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v46_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v46_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (_v2_oldRows _v46_earlier)))) (PSigma.fst (_v2_oldRows _v4_oldPosition))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v46_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (_v2_oldRows _v46_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition))))))))))))))) => (@Or.inr (Or (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))) (Or (Exists (fun (_v48_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v48_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v48_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v48_earlier))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v48_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v48_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Or (Exists (fun (_v49_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v49_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v49_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v49_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v49_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v49_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Or (Exists (fun (_v50_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v50_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (Exists (fun (_v51_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v51_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v50_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v51_rightEarlier))) (And (Exists
    (fun (_v52_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v52_radius) (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v50_earlier))) _v52_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v51_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) _v52_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v50_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v51_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v50_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v51_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v51_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v50_earlier))))))))))))))))) (Exists
    (fun (_v53_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v53_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v53_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v53_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v53_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v53_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))))))))))))) (Or.elim _v47_oldRight (fun
    (_v55_oldLeft : (Exists (fun (_v54_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v54_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (_v2_oldRows _v54_earlier)) (PSigma.fst
    (_v2_oldRows _v4_oldPosition))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (_v2_oldRows
    _v54_earlier))) (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v54_earlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v54_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))))))))))) => (@Or.inl (Exists (fun (_v56_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v56_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v56_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v56_earlier))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v56_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v56_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Or (Exists (fun (_v57_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v57_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v57_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v57_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v57_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v57_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Or (Exists (fun (_v58_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v58_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (Exists (fun (_v59_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v59_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v58_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v59_rightEarlier))) (And (Exists
    (fun (_v60_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v60_radius) (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v58_earlier))) _v60_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v59_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) _v60_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v58_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v59_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v58_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v59_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v59_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v58_earlier))))))))))))))))) (Exists
    (fun (_v61_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v61_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v61_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v61_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v61_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v61_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))))) (Exists.elim _v55_oldLeft (fun
    (_v62_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (fun (_v63_dividesWithWitness : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v62_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v4_oldPosition)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (_v2_oldRows _v62_earlier))
    (PSigma.fst (_v2_oldRows _v4_oldPosition))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (_v2_oldRows _v62_earlier))) (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v62_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v62_earlier))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))))))) => (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition) (fun (_v64_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)) _v64_pointTransport)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier) (fun (_v65_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v65_pointTransport
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition))) (And.left _v63_dividesWithWitness) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)) (_v9_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v62_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (_v9_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v66_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier))) (PSigma.fst _v66_pointTransport)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v62_earlier) (fun (_v67_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst _v67_pointTransport) (PSigma.fst (_v2_oldRows
    _v4_oldPosition)))) (And.left (And.right _v63_dividesWithWitness))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)) (fun (_v68_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v68_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)))) rfl (_v2_oldRows _v62_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v62_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v69_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v69_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition))) (And.intro
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v4_oldPosition) (fun (_v70_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)))) (PSigma.fst (PSigma.snd
    _v70_pointTransport)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (_v2_oldRows _v62_earlier) (fun (_v71_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd _v71_pointTransport)) (PSigma.fst (PSigma.snd
    (_v2_oldRows _v4_oldPosition))))) (And.left (And.right (And.right _v63_dividesWithWitness)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)) (fun (_v72_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v72_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)))) rfl (_v2_oldRows _v62_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v62_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v73_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v73_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v74_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v74_pointTransport)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v62_earlier) (fun
    (_v75_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v75_pointTransport))) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v62_earlier) (fun
    (_v76_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v76_pointTransport)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v62_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v77_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v77_pointTransport))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v62_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v62_earlier))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) (And.right (And.right (And.right
    _v63_dividesWithWitness))) (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v78_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v78_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)) (fun (_v79_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v79_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)))) rfl (_v2_oldRows _v62_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v62_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)) (fun (_v80_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v80_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v62_earlier)))) rfl (_v2_oldRows _v62_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v62_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v81_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v81_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))))))))))) (fun
    (_v87_oldRight : (Or (Exists (fun (_v82_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v82_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (PSigma.snd (_v2_oldRows _v82_earlier))))
    (And ((PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) = (PSigma.fst (_v2_oldRows _v82_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v82_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v82_earlier))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))))))) (Or (Exists (fun (_v83_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v83_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (Exists (fun (_v84_rightEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v84_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v83_earlier))) (And
    ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v84_rightEarlier))) (And (Exists (fun (_v85_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v85_radius)
    (And ((PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (_v2_oldRows _v83_earlier))) _v85_radius)) ((PSigma.fst (PSigma.snd (_v2_oldRows _v84_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) _v85_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v83_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v84_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v83_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v84_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v84_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v83_earlier))))))))))))))))) (Exists (fun
    (_v86_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v86_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v86_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (_v2_oldRows _v86_earlier)))) (PSigma.fst (_v2_oldRows _v4_oldPosition))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v86_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (_v2_oldRows _v86_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))))))))))))) => (@Or.inr (Exists (fun (_v88_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v88_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v88_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v88_earlier))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v88_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v88_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Or (Exists (fun (_v89_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v89_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v89_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v89_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v89_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v89_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Or (Exists (fun (_v90_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v90_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (Exists (fun (_v91_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v91_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v90_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v91_rightEarlier))) (And (Exists
    (fun (_v92_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v92_radius) (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v90_earlier))) _v92_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v91_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) _v92_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v90_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v91_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v90_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v91_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v91_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v90_earlier))))))))))))))))) (Exists
    (fun (_v93_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v93_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v93_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v93_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v93_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v93_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))))) (Or.elim _v87_oldRight (fun
    (_v95_oldLeft : (Exists (fun (_v94_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v94_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (PSigma.snd (_v2_oldRows _v94_earlier))))
    (And ((PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) = (PSigma.fst (_v2_oldRows _v94_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v94_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v94_earlier))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))))))))) => (@Or.inl (Exists (fun (_v96_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v96_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v96_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v96_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v96_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v96_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Or (Exists (fun (_v97_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v97_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (Exists (fun (_v98_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v98_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v97_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v98_rightEarlier))) (And (Exists
    (fun (_v99_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v99_radius) (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v97_earlier))) _v99_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v98_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) _v99_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v97_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v98_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v97_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v98_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v98_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v97_earlier))))))))))))))))) (Exists
    (fun (_v100_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v100_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v100_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v100_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v100_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v100_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))))))))))) (Exists.elim _v95_oldLeft (fun
    (_v101_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (fun (_v102_dividesWithWitness : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v101_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (PSigma.snd (_v2_oldRows
    _v101_earlier)))) (And ((PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) = (PSigma.fst (_v2_oldRows _v101_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v101_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v101_earlier))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))))))) => (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition) (fun (_v103_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)) _v103_pointTransport)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier) (fun (_v104_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v104_pointTransport
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition))) (And.left _v102_dividesWithWitness) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)) (_v9_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v101_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (_v9_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v101_earlier) (fun
    (_v105_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst (PSigma.snd
    _v105_pointTransport)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v106_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst _v106_pointTransport) = (PSigma.fst (PSigma.snd (_v2_oldRows _v101_earlier))))) (And.left (And.right
    _v102_dividesWithWitness)) (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v107_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v107_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)) (fun (_v108_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v108_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)))) rfl (_v2_oldRows _v101_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v101_earlier))) (And.intro
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v101_earlier) (fun (_v109_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) = (PSigma.fst _v109_pointTransport)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v4_oldPosition) (fun (_v110_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => ((PSigma.fst (PSigma.snd
    _v110_pointTransport)) = (PSigma.fst (_v2_oldRows _v101_earlier)))) (And.left (And.right (And.right
    _v102_dividesWithWitness))) (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v111_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v111_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)) (fun (_v112_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v112_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)))) rfl (_v2_oldRows _v101_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v101_earlier))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v113_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v113_pointTransport)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v101_earlier) (fun
    (_v114_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v114_pointTransport))) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v101_earlier) (fun
    (_v115_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v115_pointTransport)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v101_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v116_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v116_pointTransport))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v101_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v101_earlier))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))))) (And.right (And.right (And.right
    _v102_dividesWithWitness))) (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v117_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v117_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)) (fun (_v118_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v118_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)))) rfl (_v2_oldRows _v101_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v101_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)) (fun (_v119_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v119_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v101_earlier)))) rfl (_v2_oldRows _v101_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v101_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v120_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v120_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))))))))))) (fun
    (_v125_oldRight : (Or (Exists (fun (_v121_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v121_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (Exists (fun (_v122_rightEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v122_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v121_earlier))) (And
    ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v122_rightEarlier))) (And (Exists (fun (_v123_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v123_radius)
    (And ((PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (_v2_oldRows _v121_earlier))) _v123_radius)) ((PSigma.fst (PSigma.snd (_v2_oldRows _v122_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) _v123_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v121_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v122_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v121_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v122_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v122_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v121_earlier))))))))))))))))) (Exists (fun
    (_v124_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v124_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v124_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (_v2_oldRows _v124_earlier)))) (PSigma.fst (_v2_oldRows _v4_oldPosition))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v124_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (_v2_oldRows _v124_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition))))))))))))) => (@Or.inr (Exists (fun (_v126_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v126_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v126_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v126_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v126_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v126_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Or (Exists (fun (_v127_earlier
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v127_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (Exists (fun (_v128_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v128_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v127_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v128_rightEarlier))) (And (Exists
    (fun (_v129_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v129_radius) (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v127_earlier))) _v129_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v128_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) _v129_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v127_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v128_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v127_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v128_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v128_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v127_earlier)))))))))))))))))
    (Exists (fun (_v130_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v130_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v130_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v130_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v130_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v130_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))))))))))) (Or.elim _v125_oldRight (fun
    (_v134_oldLeft : (Exists (fun (_v131_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v131_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (Exists (fun (_v132_rightEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v132_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v131_earlier))) (And
    ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v132_rightEarlier))) (And (Exists (fun (_v133_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v133_radius)
    (And ((PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (_v2_oldRows _v131_earlier))) _v133_radius)) ((PSigma.fst (PSigma.snd (_v2_oldRows _v132_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) _v133_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v131_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v132_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v131_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v132_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v132_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v131_earlier)))))))))))))))))) => (@Or.inl (Exists
    (fun (_v135_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v135_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (Exists (fun (_v136_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v136_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v135_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v136_rightEarlier))) (And (Exists
    (fun (_v137_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v137_radius) (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v135_earlier))) _v137_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v136_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) _v137_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v135_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v136_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v135_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v136_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v136_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v135_earlier)))))))))))))))))
    (Exists (fun (_v138_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v138_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v138_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v138_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v138_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v138_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Exists.elim _v134_oldLeft (fun
    (_v139_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (fun (_v142_dividesWithWitness : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v139_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v4_oldPosition)) (Exists (fun (_v140_rightEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v140_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v139_earlier))) (And
    ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v140_rightEarlier))) (And (Exists (fun (_v141_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v141_radius)
    (And ((PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (_v2_oldRows _v139_earlier))) _v141_radius)) ((PSigma.fst (PSigma.snd (_v2_oldRows _v140_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) _v141_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v140_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v140_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v140_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier)))))))))))))))) => (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition) (fun (_v143_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) _v143_pointTransport)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier) (fun (_v144_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v144_pointTransport
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition))) (And.left _v142_dividesWithWitness) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (_v9_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v139_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (_v9_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (Exists.elim (And.right
    _v142_dividesWithWitness) (fun (_v145_rightEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (fun (_v147_dividesWithWitness : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v139_earlier))) (And
    ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v145_rightEarlier))) (And (Exists (fun (_v146_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v146_radius)
    (And ((PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd (_v2_oldRows _v139_earlier))) _v146_radius)) ((PSigma.fst (PSigma.snd (_v2_oldRows _v145_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) _v146_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v145_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v145_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v145_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))))))))))) => (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition) (fun (_v148_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) _v148_pointTransport)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier) (fun (_v149_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v149_pointTransport
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition))) (And.left _v147_dividesWithWitness) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (_v9_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v145_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (_v9_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v139_earlier) (fun
    (_v150_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst _v150_pointTransport)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v4_oldPosition) (fun (_v151_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => ((PSigma.fst
    _v151_pointTransport) = (PSigma.fst (_v2_oldRows _v139_earlier)))) (And.left (And.right _v147_dividesWithWitness))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v152_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v152_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (fun (_v153_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v153_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))) rfl (_v2_oldRows _v139_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v139_earlier))) (And.intro
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v145_rightEarlier) (fun (_v154_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst _v154_pointTransport)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v4_oldPosition) (fun (_v155_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => ((PSigma.fst
    _v155_pointTransport) = (PSigma.fst (_v2_oldRows _v145_rightEarlier)))) (And.left (And.right (And.right
    _v147_dividesWithWitness))) (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v156_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v156_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (fun (_v157_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v157_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)))) rfl (_v2_oldRows _v145_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v145_rightEarlier))) (And.intro
    (Exists.elim (And.left (And.right (And.right (And.right _v147_dividesWithWitness)))) (fun (_v158_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v159_dividesWithWitness : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v158_radius) (And ((PSigma.fst (PSigma.snd (_v2_oldRows
    _v4_oldPosition))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd (_v2_oldRows _v139_earlier)))
    _v158_radius)) ((PSigma.fst (PSigma.snd (_v2_oldRows _v145_rightEarlier))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition))) _v158_radius))))) => (Exists.intro _v158_radius (And.intro (And.left
    _v159_dividesWithWitness) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v139_earlier) (fun
    (_v160_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd _v160_pointTransport)) _v158_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v161_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (PSigma.snd _v161_pointTransport)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (_v2_oldRows _v139_earlier))) _v158_radius))) (And.left (And.right _v159_dividesWithWitness))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v162_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v162_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (fun (_v163_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v163_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))) rfl (_v2_oldRows _v139_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v139_earlier))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v164_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd _v164_pointTransport)) _v158_radius))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v145_rightEarlier)
    (fun (_v165_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (PSigma.snd _v165_pointTransport)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (_v2_oldRows _v4_oldPosition))) _v158_radius))) (And.right (And.right _v159_dividesWithWitness))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (fun (_v166_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v166_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)))) rfl (_v2_oldRows _v145_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v145_rightEarlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v167_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v167_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v139_earlier) (fun
    (_v168_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v168_pointTransport)))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v145_rightEarlier)
    (fun (_v169_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v169_pointTransport))) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v145_rightEarlier)
    (fun (_v170_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v170_pointTransport)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v145_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v139_earlier) (fun
    (_v171_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v171_pointTransport))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v145_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v145_rightEarlier))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v172_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd _v172_pointTransport)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v139_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v145_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v145_rightEarlier))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v145_rightEarlier)
    (fun (_v173_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v173_pointTransport)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v145_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v145_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v139_earlier) (fun
    (_v174_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v174_pointTransport)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v145_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v139_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v145_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v145_rightEarlier))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v175_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd _v175_pointTransport))))
    (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v145_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v145_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_oldRows
    _v145_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v139_earlier))))))))) (And.right (And.right
    (And.right (And.right _v147_dividesWithWitness))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v176_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v176_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (fun (_v177_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v177_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))) rfl (_v2_oldRows _v139_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v139_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (fun (_v178_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v178_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)))) rfl (_v2_oldRows _v145_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v145_rightEarlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v179_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v179_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (fun (_v180_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v180_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))) rfl (_v2_oldRows _v139_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v139_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (fun (_v181_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v181_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)))) rfl (_v2_oldRows _v145_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v145_rightEarlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)) (fun (_v182_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v182_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v145_rightEarlier)))) rfl (_v2_oldRows _v145_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v145_rightEarlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)) (fun (_v183_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v183_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v139_earlier)))) rfl (_v2_oldRows _v139_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v139_earlier)))))))))))))))))) (fun
    (_v185_oldRight : (Exists (fun (_v184_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v184_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v184_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (_v2_oldRows _v184_earlier)))) (PSigma.fst (_v2_oldRows _v4_oldPosition))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v184_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (_v2_oldRows _v184_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))))))))))) => (@Or.inr (Exists (fun (_v186_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v186_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (Exists (fun (_v187_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v187_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v186_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v187_rightEarlier))) (And (Exists
    (fun (_v188_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v188_radius) (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v186_earlier))) _v188_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v187_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) _v188_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v186_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v187_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v186_earlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v187_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v187_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v186_earlier)))))))))))))))))
    (Exists (fun (_v189_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v189_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v189_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v189_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v189_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v189_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))))))))))) (Exists.elim _v185_oldRight (fun
    (_v190_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (fun (_v191_dividesWithWitness : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v190_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v4_oldPosition)) (And ((PSigma.fst (_v2_oldRows _v4_oldPosition)) = (PSigma.fst (_v2_oldRows _v190_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd (_v2_oldRows _v4_oldPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (_v2_oldRows _v190_earlier)))) (PSigma.fst (_v2_oldRows _v4_oldPosition))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_oldRows _v4_oldPosition)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v190_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (_v2_oldRows _v190_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition)))))))))) => (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition) (fun (_v192_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)) _v192_pointTransport)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier) (fun (_v193_pointTransport :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v193_pointTransport
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition))) (And.left _v191_dividesWithWitness) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)) (_v9_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v190_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (_v9_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v190_earlier) (fun
    (_v194_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))) = (PSigma.fst _v194_pointTransport)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v4_oldPosition) (fun (_v195_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => ((PSigma.fst
    _v195_pointTransport) = (PSigma.fst (_v2_oldRows _v190_earlier)))) (And.left (And.right _v191_dividesWithWitness))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v196_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v196_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)) (fun (_v197_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v197_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)))) rfl (_v2_oldRows _v190_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v190_earlier))) (And.intro
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v4_oldPosition) (fun (_v198_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier))))) (PSigma.fst _v198_pointTransport))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v190_earlier) (fun (_v199_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd _v199_pointTransport))) (PSigma.fst (_v2_oldRows _v4_oldPosition))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v200_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd _v200_pointTransport))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (_v2_oldRows _v190_earlier)))) (PSigma.fst (_v2_oldRows _v4_oldPosition))))) (And.left (And.right (And.right
    _v191_dividesWithWitness))) (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v201_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v201_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)) (fun (_v202_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v202_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)))) rfl (_v2_oldRows _v190_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v190_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v203_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v203_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v4_oldPosition) (fun
    (_v204_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v204_pointTransport)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows _v190_earlier) (fun
    (_v205_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd _v205_pointTransport)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v4_oldPosition)))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_oldRows
    _v190_earlier) (fun (_v206_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v206_pointTransport)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (_v2_oldRows _v190_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (_v2_oldRows _v4_oldPosition) (fun (_v207_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v207_pointTransport))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows _v190_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (_v2_oldRows _v190_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_oldRows
    _v4_oldPosition))))))) (And.right (And.right (And.right _v191_dividesWithWitness)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v208_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v208_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v4_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)) (fun (_v209_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v209_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)))) rfl (_v2_oldRows _v190_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v190_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)) (fun (_v210_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v210_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v190_earlier)))) rfl (_v2_oldRows _v190_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow _v190_earlier)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)) (fun (_v211_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v211_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v4_oldPosition)))) rfl (_v2_oldRows _v4_oldPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_oldRows _v3_newRow
    _v4_oldPosition))))))))))))))))))))))))))))) (fun (_v212_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v213_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v214_equality : (_v212_naturalA =
    _v213_naturalB)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v212_naturalA (fun (_v215_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v215_rewriteNatural _v212_naturalA)) rfl _v213_naturalB _v214_equality)))))

theorem appendingAValidRecipeRowKeepsTheWholeRecipeValid (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_newRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) (_v5_oldRowsValid : ((∀
    (_v4_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))), (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps
    _v2_rows _v4_position)) : Prop)) (_v6_appendedRowValid :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) : ((∀ (_v7_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow) _v7_position)) : Prop) :=
  ((fun (_v9_checkedAtDeclarationType : ((∀ (_v8_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow) _v8_position)) : Prop)) =>
    _v9_checkedAtDeclarationType) (fun (_v10_rowPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    ((fun (_v11_expectedProof : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow) _v10_rowPosition)) =>
    _v11_expectedProof) (xmlSumElim% ((fun (_v12_last :
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)) = _v10_rowPosition)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)) (fun (_v13_pointTransport :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow) _v13_pointTransport))
    _v6_appendedRowValid _v10_rowPosition _v12_last))) ((fun (_v15_oldPosition : (PSigma (fun (_v14_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)) _v14_oldPosition) = _v10_rowPosition)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) (PSigma.fst _v15_oldPosition)) (fun (_v16_pointTransport :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow) _v16_pointTransport))
    (appendingARecipeRowPreservesEveryOldValidityWitness _v1_steps _v2_rows _v3_newRow (PSigma.fst _v15_oldPosition)
    (_v5_oldRowsValid (PSigma.fst _v15_oldPosition))) _v10_rowPosition (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)) (PSigma.fst _v15_oldPosition)) (fun (_v17_pointTransport :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) (PSigma.fst _v15_oldPosition)) _v17_pointTransport))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)) (PSigma.fst _v15_oldPosition)) (fun (_v18_pointTransport :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    _v18_pointTransport (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)) (PSigma.fst _v15_oldPosition)))) rfl
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) (PSigma.fst _v15_oldPosition))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.omittingTheLastColumnKeepsThePreviousColumnOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) (PSigma.fst _v15_oldPosition))) _v10_rowPosition (PSigma.snd
    _v15_oldPosition)))))
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorSemantics.ColumnExpansion.omittedColumnOrItsRemainingIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)) _v10_rowPosition))))))

def appendAtKnownLastPosition (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_oldValid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v6_makeRow : (∀ (_v5_request : Unit),
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow)) (_v7_validAtTheNewPosition :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows (_v6_makeRow Unit.unit))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) : (WrittenRow _v1_steps _v2_rows (_v6_makeRow Unit.unit))
    :=
  ((fun (_v8_record : (WrittenRow _v1_steps _v2_rows (_v6_makeRow Unit.unit))) => _v8_record) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) (PSigma.mk (fun (_v9_requestedAt :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) =>
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows (_v6_makeRow Unit.unit)) _v9_requestedAt))
    (PSigma.mk ((fun (_v13_expectedProof : (PSigma (fun (_v10_indexEmbedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v11_oldPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (_v10_indexEmbedding _v11_oldPosition)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v11_oldPosition))) : Prop) ((∀ (_v12_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows (_v6_makeRow Unit.unit) (_v10_indexEmbedding
    _v12_oldPosition)) = (_v2_rows _v12_oldPosition))) : Prop))))) => _v13_expectedProof) (PSigma.mk (fun (_v14_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v14_oldPosition)) (And.intro (fun (_v15_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v15_oldPosition)) (fun (_v16_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows (_v6_makeRow Unit.unit) _v16_oldPosition)))))
    (And.intro (appendingAValidRecipeRowKeepsTheWholeRecipeValid _v1_steps _v2_rows (_v6_makeRow Unit.unit) _v4_oldValid
    _v7_validAtTheNewPosition)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows (_v6_makeRow Unit.unit)))))))

theorem theNewRecipeOrdinalIsExactlyTheLengthOfTheOldRecipe (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v1_length)) = _v1_length) :=
  ((fun (_v7_congruenceOnNat : (∀ (_v2_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v3_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v5_operation : (∀ (_v4_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v6_equality :
    (_v2_naturalA = _v3_naturalB)), ((_v5_operation _v2_naturalA) = (_v5_operation _v3_naturalB))))))) => ((fun
    (_v8_checkedAtDeclarationType : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v1_length)) = _v1_length)) => _v8_checkedAtDeclarationType) (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v9_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_trialBound)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v9_trialBound)) = _v9_trialBound)) rfl (fun (_v10_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (fun (_v11_previousTrial : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v10_previousTrialBound)) = _v10_previousTrialBound)) => (_v7_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v10_previousTrialBound)) _v10_previousTrialBound (fun (_v12_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_arithmeticArgument)) _v11_previousTrial))) _v1_length))) (fun (_v13_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v16_operation : (∀ (_v15_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v17_equality : (_v13_naturalA = _v14_naturalB)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_naturalA (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v16_operation _v13_naturalA) = (_v16_operation _v18_rewriteNatural)))
    rfl _v14_naturalB _v17_equality))))))

theorem appendedCropUsesItsExactEarlierRecipeRow (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_newRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) (_v4_positiveFields : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v3_newRow)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v3_newRow))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v3_newRow))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v3_newRow)))))))) (_v5_source :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v6_firstCoordinateBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (_v2_rows _v5_source)) (PSigma.fst
    _v3_newRow))) (_v7_secondCoordinateBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (_v2_rows _v5_source))) (PSigma.fst (PSigma.snd _v3_newRow)))) (_v8_rateBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v3_newRow))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v5_source)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows _v5_source)))) (PSigma.snd
    (PSigma.snd (PSigma.snd _v3_newRow)))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) :=
  ((fun (_v12_symmetryOfNat : (∀ (_v9_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v10_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v11_equality : (_v9_naturalA = _v10_naturalB)), (_v10_naturalB =
    _v9_naturalA))))) => ((fun (_v18_congruenceOnNat : (∀ (_v13_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v14_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v16_operation : (∀ (_v15_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v17_equality :
    (_v13_naturalA = _v14_naturalB)), ((_v16_operation _v13_naturalA) = (_v16_operation _v14_naturalB))))))) => ((fun
    (_v19_checkedAtDeclarationType :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => _v19_checkedAtDeclarationType) ((fun
    (_v20_expectedProof : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => _v20_expectedProof) (And.intro (And.left (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v21_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v21_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v21_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v21_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v21_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v22_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v22_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))) (And.intro (And.left (And.right
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v23_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v23_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v23_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v23_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v23_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v24_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v24_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))))) (And.intro (And.left (And.right
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow
    (fun (_v25_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v25_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v25_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v25_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v25_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v26_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v26_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))) (And.intro (And.right (And.right
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow
    (fun (_v27_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v27_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v27_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v27_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v27_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v28_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v28_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))) (@Or.inr (Or
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))) (Or (Exists (fun (_v29_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v29_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v30_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v30_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v31_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v31_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v32_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v32_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier))) (And (Exists (fun
    (_v33_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v33_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))) _v33_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v33_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))))))))))))))))) (Exists
    (fun (_v34_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v34_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))))))))))) (@Or.inl (Exists (fun (_v35_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v35_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v36_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v36_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v37_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v37_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v38_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v38_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier))) (And (Exists (fun
    (_v39_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v39_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))) _v39_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v39_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))))))))))))))))) (Exists
    (fun (_v40_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v40_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))))) (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) (fun
    (_v41_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))) _v41_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_source)) (fun (_v42_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v42_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v5_source) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_source) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v43_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v43_arithmeticArgument)) (_v12_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v12_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) (theNewRecipeOrdinalIsExactlyTheLengthOfTheOldRecipe (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps)))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v44_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))) (PSigma.fst _v44_pointTransport))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v45_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst _v45_pointTransport) (PSigma.fst _v3_newRow)))
    _v6_firstCoordinateBound (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v46_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v46_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))) rfl (_v2_rows _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_source)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v47_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v47_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v48_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))) (PSigma.fst (PSigma.snd
    _v48_pointTransport)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (_v2_rows _v5_source) (fun (_v49_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd _v49_pointTransport)) (PSigma.fst (PSigma.snd
    _v3_newRow)))) _v7_secondCoordinateBound
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v50_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v50_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))) rfl (_v2_rows _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_source)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v51_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v51_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v52_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v52_pointTransport))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v52_pointTransport)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v53_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v3_newRow))) (PSigma.snd (PSigma.snd (PSigma.snd _v53_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v53_pointTransport))) (PSigma.snd
    (PSigma.snd (PSigma.snd _v3_newRow)))))) _v8_rateBound
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v54_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v54_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))) rfl (_v2_rows _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_source)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v55_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v55_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))))))))))))) (fun (_v56_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v57_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v59_operation : (∀ (_v58_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v60_equality : (_v56_naturalA = _v57_naturalB)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v56_naturalA (fun (_v61_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v59_operation _v56_naturalA) = (_v59_operation _v61_rewriteNatural)))
    rfl _v57_naturalB _v60_equality))))))) (fun (_v62_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v63_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v64_equality : (_v62_naturalA = _v63_naturalB))
    => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v62_naturalA (fun (_v65_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v65_rewriteNatural
    _v62_naturalA)) rfl _v63_naturalB _v64_equality)))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath

end
